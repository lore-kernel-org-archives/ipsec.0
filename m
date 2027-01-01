Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814272;
	b=KgH0VLAxyVwZmph0ZORlj6PaJytTs9EEOOyYV7vLW53E1MZe1CjJ3eXKk6wbNx+bcXP2
	 G0Q+PFcr4SkGnWFb+IdtCAN6US4MMPX7KNwRc7bKDyCWg2FoFlpwe+SKC0URtnby7T5/J
	 QmkJ4Fwv6WTkAHM2lUAeOE/5cEKtMZVqzL4ysXVLXkkUoux1L/jbrSGR3RNspVznaSR3x
	 sRWouhp1vRXfJmnrsC0nWwz3+XSgre9F81viWWJcgIKZbv9ZF9r8d5Nu+bpjuyxM6L/jZ
	 oL0EkqIZ6xyag91ADMYc27gXLpmVM06sTCy4iZXoGawSlKB2UA4zBi+CksvtaRzZWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
	b=KRTzYLSgFO2kFhXRf2CbBWS1hCeD5Kr/V/qt+oFJleQ0/X4a1iHN1nWUWPLnrPHdY/d0
	 KqOrCxTm7XzJJHCeRlDw7eLvoW8NxNqmT2plgy81W6tLThkgyh+dFZ2K6ootd69QWLX8B
	 +UbBp03sLeVSzi6h9YZxbGf2+WdZqPPX2qJgb8M+j2XKMbekL+NIrFqj9vAzIxEv5U2RC
	 ZOS5TmPTcxvhHMt3JIub6p3b+N/7TwDsmBHQP7nUp8eh/V5NGMiF8F/qDkDk8XF56KRA5
	 yMD5tolX9FwIOizpa+l7sppNDo1jneguJSO4hL5l48IYY9kD59KBKJ2l8XAQCtnWokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heDorRLj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E102C606A31F
	for <ipsec@lists.linux.dev>; Fri,  1 Jan 2027 14:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E102C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heDorRLj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso30221515ad.0
        for <ipsec@lists.linux.dev>; Fri, 01 Jan 2027 06:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814271; x=1799419071; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
        b=heDorRLj5Gm4LiJNicv11PHe90T6E6tkWzrEUSdwBtoCLKOmXWQ/QewxVIRbh2XYfd
         1WTEH580MieeCqCHvNPc81s8ySJMq9PAZ0wMbUlCunYzErUEm7Qq0/3eSnKlR2Qsfxf0
         LrPh9PNzp7B8sSAGOEOQK2iOfu4mWY+yOdWyi2O/MK2uJOsRD5pjybPFw8LIYilb1tGe
         5oj8CWajDhk+qucBBXI09Aj18tyhA0fAwUOYlVvUao7eP/tI950rnUpjc/BH1JG6neQs
         uGNLHgAtYAZOCibrC3zHwmcqx+KgFV2XUoUEqmMq0KAYdyMcV4F6vDfz1bTw2c5yzgFV
         YDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814271; x=1799419071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaLDaMm1CXWxvBpglgGjigqMIBxeVoajaMU8sjLSyqU=;
        b=oW1syX4QYYziJ7bh7CqsYxhE8THi+DWYzQBG7YxMqn1P7aiy8Yldpb23ZkA3oSFHca
         LPrhkoEARNYDrzpr3riqrGEGKhFyxYEkwH+AXR/VSEhHQWgBc+uk2zTvXlnTrwKdekBJ
         eokeHaGeI5Jl12Qvnub/gvakK7ITuiry5cUFmKxNhgZrzjNOXHyT7+GNACzWh/O34a0K
         IdIq3Wlk9Bu/QyidoXHmd2RMuNjKkQR0u1ETowj+yOmO14rnRa2wk3hrRcBtccKtykcH
         02EgjiYNGskeyAo+vCDfqH8KPjq8GacKcgI9eOsa5qIYtEMWN/T3Kas/wiDB7WmASUe/
         EzDw==
X-Forwarded-Encrypted: i=1; AL+hErGeshC6z4aZBmQxfeZtU7vwqmQKAcT8Rd5I2Q7l1IyQbDGu/Y2rW8Rfhtde+Fy3YJpgIrEwkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHz11pn/oEJmN0+gQsMeJZ9JhyzB/T3UL5aqmUvWBdhbXqSzUoW
	kyVls9IoYW/BxZAEy3Cr462WX59C7kTb5fN5AsnlJ5RBk7+dktNTGySZ
X-Gm-Gg: AZFdTZeqsYnK6GYFMzwZ/S0LrBWyAgiihHZoLA+s+NZuSOGKsvpOaD8xPTbqaENugbQ
	bZsfTkiJ/QTqfCiZ1A9ONWQV6JPnxJkggkR+vvQev95BffFzGV4CF3Xq3zAtsU33O8j+JTaGrI2
	2XIsd0SZ+Lq2FhlrRpVlZ5Hm4Oy9bo+avA4TSYGpSi+nkSS1frzv0ESmWBWosxcvKc8HucMKExn
	ofyznOk84veHnG5dM8OczfwtbgaPznRyr7gkqLpAs0TdAdn30CGuDTsPAqf8/po459wB4ZozzdF
	ma4LMI/e4O1p7bL88SniDGuiPe4XqPT1yGlqf9UvkF3C6VaAYQ8ms90t2pgSmFf5icn7YO9Pu1s
	noy91cENd62edDNaFNJU1z9XdmPzp6qJ1cXNHRHCOrE/3clIFSR5YndVCYJ2TLSaWDncp1H8QEI
	iuLx1hQPxwJoWp+HQCXlgKldy9nFmYphKIKJeM2uC9Tynj15e4TifQhD43hd7yGWGMoISjnreAF
	J6grUruArgM7i8y7Atm9/uoMs0vFwbBtfpdJlKvlU0zjx4nNznwx6FrkBTJQGAVdIXe/TZYhGyn
	q/Frv+hbw7lKr5I2LuhUVyq0ybeiMhOEO1bVoDMgGZD/lk/EB7kvYBVl3DI9HNMg
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr26181309a91.7.1798814271163;
        Fri, 01 Jan 2027 06:37:51 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm23664530a91.3.2027.01.01.06.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:37:50 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Bruno Produit <bruno.produit@trailofbits.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()
Date: Fri,  1 Jan 2027 23:37:43 +0900
Message-ID: <20270101143743.496-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229015114.84-1-sbfmt06@gmail.com>
References: <20261229015114.84-1-sbfmt06@gmail.com>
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

On Tue, Dec 29, 2026 at 10:51:14AM +0900, Minjun Choi wrote:
> xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()

Please ignore this patch. It is for the same bug as Bruno Produit's patch
"xfrm: espintcp: reserve partial message during allocation", which was
posted first:
https://lore.kernel.org/netdev/20261002102447.148835-1-bruno.produit@trailofbits.com/

That one is not in ipsec.git yet. Sorry for the noise, I had missed it.

Thanks,
Minjun
