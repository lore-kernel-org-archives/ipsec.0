Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489041;
	b=K4LOlQLtyEGFa+TLliKVSgFG6NoqwQsMaMO3bnOThCShMO9R5HG4hyaepRNLNwRULauf
	 A2jy/Tqx5QNyAIVN0A+R6VseZBHS4geYv3pVSfRqXFn4T27kabxb5UuDC15KXpXSWqODo
	 scB8AGZ50A9DUrOkV3/s9REP/8igucj9rR2Ljl0Ks69DGP1n+YR+aE3oWcAjvibkspZOw
	 zqabiBSMQX1+4xvB6S19VAcmVwpaGVFz9KATXBF0uV8UqyRpTjzCnQU8/0klgdR2L1QfT
	 JDRh1TdCawl8doDRfjnpsqGloiLJXR+RVjYZsLL0SLxAdEVGA+hJOOhHtX0511AW/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
	b=T5UeiXWzGZZw7kY8EWFTZK/Ayi3XYt1+cdUmisDlyH4VYp4FlMVlbMslzbKqjEC7zcA3
	 Dq8muuTHTa4HdDUxYdrDgqxUFDq5L63Vfu4H0TnzVY0Pv3JUNVAkP+QN9n5/TNrfwGvO5
	 E5orI7U8vIxFUS1CzWwQeT8+H2Tsk4vTGnjD3iSPlJwY2pLdlqh7KGQzf8p+UATGgA8If
	 FCs+w5HYGhWxi8zH9psOOuxyv1qEJ80WgO3xMzlufY5MVUpPK6C3wo6yHWsGibytD+rGw
	 VK2ONfd1eaRgmvHHz3fBL1AuaI4ZBjAgf7IZObMXmkaUKsxDaUlxR9PnnSy5e8aptQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwYInxS5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115B3606A32F
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 06:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwYInxS5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3873d290514so61472eec.1
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 22:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489040; x=1798093840; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
        b=zwYInxS5u4x0IhoqEgyzdnc0uTKlHNB/24BJkz+yC6apITYuFrU2NAFYchfQXSDrzM
         xj3Icbr4U2ukMymb0cWrHReZMsfNYW5m5xeMZ64qsgAXgyhtCdnwemTolQafQaKh33pG
         VE+tJYxXGnocNRtIpxpPhovwhFg/raev2bt/raxLN3bUDGseuAP4q2EZttMynBICILUc
         7+BPTS/tzoOzD+lJexKh0X2dHswWSZ5DHbq3s92+d/3bjCAM5wkJts1kQ1vMozNFDrdd
         hcyxl1HQfHDRZdXT/xph8lSuQlJmJWl7LM7w94HyWG2S06OywDbog/Iai7bzPilW0Med
         JD1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489040; x=1798093840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bCiZU6OzcnteRmGhjjXvR7WXGc/oAhvrFULg+MmTbx4=;
        b=SysGmXmusbiH8iFbmU8h5k0xlAoAJEdS/vymffMk5k4zMoHNvj5Z4oErGfDS/om2y/
         HYzyPiCNf5tC99hUX4yxps90wJYbwniWAGs+wNgRjbBAl8Q9B43NxaNQavFTBOFgs3cM
         OMOt6OnWWTlyYMnGq8fZVCAJD45CeBEnHhqBVTM0lpRHi+VztQRs9sVOwmwnsO4ZhYzp
         a12W4htCIXs8r4Lw1f2PL7SEhCMqh2T9rZG3IajjJo3tQusDi3k59yE9FJny7HFpumzB
         GBnPWXRJbZ8AmoEFLD9eSnr9U/nanVIcZdi/Izmd2DaS3p4gEQEaKbJSdxvwLQrnj9jr
         Q5Cw==
X-Forwarded-Encrypted: i=1; AL+hErGJkBChslUS5v6DYkHTwmNrxzKLNpUNGYaNhPNEsqa4nyxN+TkSPXCsMjUGn9YJ+c9R/Q94qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uECEhlRvKKlVl5nExy115zNyYE2Vwhkt9ED2NpBXx63BY+W2+v0
	+zs/CR6ExwylZGVtP6TG5GfX8gmLWU8yYIXOPU15t5H/E+Qfa8AQc61j
X-Gm-Gg: AZFdTZcoAAyWtqnWC8iTZ8jXGeG33u6F73r++CXzYC6/DRCzjTWtLC7UUsqFtA4opNM
	KeXa70ptWJt6lJWGYBw2G5oZ6HZ0/l6qCsdDN06tQdr8FQapjk9vvPCPO6B40wlLdvHhVCuoBjJ
	jZssFnuA4lKd9sin95GeWYyJnL0FkVzeT/q98KX013ZKZgZ+1dmpb397LGm7P78Hv5uQBQgKrkn
	1+RAtnZvMFZQCXk4VQzgEe7/nYEYYbtzwnp/HpwV0S5lHirG5JSOjFl8TPkswEdnfC5R28YMpGs
	Tl6zITlI8WUqnhl/fotUkJUZqNHXsNMI9d5Q7QkXfI6+zjvwKFHe9DlH31qnDYEAj6XfglR9hUm
	foZnFSjjZsvKE24tmp6xdrYoWQtJpkaz+JPu0F8RJg7rUWZa83ZSF3xIoHbwo06a5k3VsETCCrY
	qL/dO3zOI1EojF0s+92VJv2gtJskRLbwVofe/TuzS5xfavuBuaYuCGAujk6NSkeb1V+w4I+FE0N
	VJyqZ5MHb/hac+3m6FsC/bM9dzNWEHspnjEKYG+dxCuwqXkCcPdUCSwnHMHo71bKdAoxKOIWYBb
	PwdWTK58mvnX4PUn4QQptetY4H5LXyX2TUKgyeTyTv0qEJ40k5q5hAiKayc5o33GyEBh0tGJuFz
	dN+a5LqkBzL/lkk/BSIzAkY+b2r3NcEeSlfPde7flbNgONeL4F9TF9+VO
X-Received: by 2002:a05:7023:c9da:20b0:1b5:88a5:80a with SMTP id a92af1059eb24-1bc0b0ae648mr1030638c88.2.1797489039976;
        Wed, 16 Dec 2026 22:30:39 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm19806588eec.13.2026.12.16.22.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:39 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Miika Komu <miika@iki.fi>,
	Kazunori Miyazawa <miyazawa@linux-ipv6.org>
Subject: Re: [PATCH ipsec] xfrm: refuse a transport state that does not match the packet family
Date: Thu, 17 Dec 2026 15:30:23 +0900
Message-ID: <20261217063024.109483-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
References: <ayNSdVFI-oS50MVs@gondor.apana.org.au>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 12:09 PM +0900, Herbert Xu wrote:
> So this is just a bug in PF_KEY, you should fix it there rather than
> polluting the common path.

PF_KEY is one of three ways in, and the other two need only xfrm_user.
XFRM_MSG_MIGRATE can move the tunnel template of a valid
[ESP tunnel IPv4][AH transport IPv4] policy to IPv6 endpoints, and
nothing checks the transport template that follows it. And a sub
policy with an IPv4-in-IPv6 tunnel template and a main policy with an
IPv4 transport template each pass validate_tmpl(), but are put into
one bundle for the same flow. I reproduced the problem through both
of these with PF_KEY not involved.

I'll send a v2 that fixes each of them where the templates come in:
parse_ipsecrequest(), xfrm_policy_migrate(), and for the sub policy
case a check in xfrm_tmpl_resolve() that only runs when a sub policy
and a main policy are combined. xfrm_bundle_create() stays as it is.

Thanks,
Sanghyun
