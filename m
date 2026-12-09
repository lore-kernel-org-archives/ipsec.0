Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825277;
	b=IEPbVul8N6bsc7+j03D0Xeqh+ilNJK4sjCkdWiJPpZKUknk19D7Doqy9/bWk6sg1ik5a
	 sHUFs1/xY6eQVd9cZZIgV+s4JHYMNidyDkJDkBsr//avWjhta/etzX+VGw8XXevWP6l8k
	 FQoU5IROT75uTQ4vyxsYfrD0mMQ+2Gd0vEmS68GFRX12lHHEzcLf7J32KgSoZsYPZvgc/
	 xP2UdSZbLYCX2W8di59kIVwJYzF62PpOK4mWW22F/P80bTybOoCMwS95vUptAIbLK1iFd
	 c9wHmm53yZ1R3S6hpZRFczwP0XM/lDTGcoS6WARAL6pEfixPJ34qoeCF2Pe9p2OPjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
	b=n+URmLiObQ4Zjq7fR0IEZKjnB7R7FKwIWpxshgbFGcdmcO2TVXJfynfR86/I9TJyW8Q0
	 qIk/DQjeqo079i58Hiq4/7TqTVeYiBbvqcqKczuzSpHeNZ6LZnmMNW0GN5z1bbuOXscF7
	 TTZt290+0etYsu6I9IUe8SWo42AVSutoNtiqGf6XHQeJ5Ct09/6LxlwE3qklvrPVIVyfs
	 80RfCjyMOk4k31GO1qzxr+JzVJ4d3wt96GBOeZnxiwXF8tXnYAUxYliCFGUWYbhuuTt0o
	 2aVP1JS9E4x1lT+sPqd5dQjUggy532p6PPEILQLulVKNYNT8ucQ/voNkldACkWGmWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=akcSRHEJ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5224606A330
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 14:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5224606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=akcSRHEJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso1102245e9.3
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 06:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796825275; x=1797430075; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=akcSRHEJftIJF7EGxhvXVyIB0ZNW5ePbUwv0ZLmpkX+IzPb8vNoUEFznKh5+wSP/l0
         RBlDhg3mepI6NEdBbXdnmbw+koY+OW9Ed/2ww8r57kEu7GuYxxmrzHvJGLGHLaPbTtkO
         gGLZ/OJJHRUb0QnsE2mWOi7x4KibeQPJSpQ94brRdpswQwUPDqrMb43R/LR5Ooa3Ngo6
         wQc78jjhsC6C4myOHpmT1WCoxxrUsqfyYxryExKbH5t+VnhXeV9xxKufehZ8TPYpwiXZ
         j6NMKqm1YeRBoBTriI4yX+QfTn+D2bXKdtLTIwRSn9NbY/6seEkW3XHvGNkvQ3hEZ04j
         jjng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825275; x=1797430075;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=qmxbIYtYG8cqHf0WECtHpQ3AaHXF+MMZGmyZruSuIUFA5oNVurnUYHgwR68hFkAtnV
         Rythjmwf0H2OG7w7/hGvksIW91PYczHi9UYynsLW+VLEs6AYO4bNkLI4OUYl0kybq6UT
         c/QEqvQQA2DqzuF4OehEtFW/JS8K2QBK9p37Z1zvCNBMbdgBEBuEQesLAfwDCDPNZZcx
         U+aYhPMOq7EgYXkSGKLmP4dGYBezCSAkOTRqQukfj/f6RTOBgJnsRAxMZ66IUfJOv7XZ
         XPA2h4zR5rjYwrnk0tPDKdmlgqzAEjER5KXh/nThiRyK3sdJnLMgF+3pWcCd4HgOs2tj
         903A==
X-Forwarded-Encrypted: i=1; AL+hErHl8lEbeuolqIBMdo2AAaSWccGXp4SVtr8ULSSdqm8C/eDTFzARl/WnEJvOz02Em1BJg+gMkQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8TSwprOl4JmbobDbwoeE8L+VAWZeNQQX/a4n9ie/x9+KLxM1TX
	pOzRtTs+9+KPhAE+4OE89E+Z4HYV2Niba0OhuB5O2tf/HXEqxlrnoMXeKBngcsXPI/0=
X-Gm-Gg: AZFdTZfwbvwWNmCA/AYtURWSXwsdpxGg43KCrdGZF1Zcek+s9AhUHSbZnmgRDcqYano
	TnUWKSh9bcVhBJQo8k4oIUSQeLA2g6J5q2wpzUxN5X6X0diJHUyQyO6/STZkqnDbINw1ikSK5lV
	at1RVXrkRCLqmlwZz/zqj9xTLoHyw05ZHApOWByvm2geU7q7DzWa+de/ZkxvcNe0xYBXlqc44MJ
	6A03A2GO9HakpjUXGsJPd8e6pD2B78YecAVfIwFW60uE6sqaMFfU5LresvJYTxCocx44eOChdQJ
	3sKpzFApLMzpt9EQ5bEErCFFzekhK2zch9kqSiqIJAhSFtXb1fE25Yd/cuyfQ9QeLi6HW8JYS2E
	sJMN2b/eiQ1U4yRiHEjxZofJwvpMiUtfaur9u1Y7iiktLZ24Y9pw9E156Fi80A7YLhukJXmIizQ
	7XkNeUyiPP9JZ/6C4TFOx12tYkhUXUC3oxNESCSB96FY+7gQ46bRjScifhu4FLeFVb+nnU2kBHb
	z8aF17PhHaKn92hn9gAuULjW//QgNM4qi23s17pGofFLIeT9wyoOPdAq9qbM2cJ6f+BYnofOf0J
	kOeHeU4ViIM8hv209mWGfQAeqWJN5QQB9DFNOto0STALcV58drK4tYKo6bFnEv5o62mzUyZxYDP
	QuPec
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr19514225e9.2.1796825275113;
        Wed, 09 Dec 2026 06:07:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d05415sm38719235e9.12.2026.12.09.06.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:54 -0800 (PST)
Message-ID: <946158c9-fa70-4806-8034-497c37468d46@6wind.com>
Date: Wed, 9 Dec 2026 15:07:53 +0100
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 09/12/2026 à 11:37, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete, once after
> all policies are unlinked by a flush, and after the replaced policy is
> unlinked by an insert. xfrm_policy_delete also runs from the policy
> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> run once for each expiring policy, so leave it to a work item, which
> coalesces the expiries into one walk in process context. Until the work
> runs, an IPv6 socket can still send through a route cached while the
> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
> atomic_inc, so order the unlink before it. Socket policies
> only apply to their own socket and are left out.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
