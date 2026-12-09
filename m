Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820061;
	b=Ifw3WYtF1g7Ziwy8McI9jwXsx38ScoeWQ/L7RP/ib3eTaLe5hBDoqacjgz9iCl/H7eAU
	 PWjun0SGd6mC/LLVVrx08XI/vyToW4JpEu2C/US+L4nv8mx89PyQpgEjE86Vlk6kF5mGu
	 iQoN8VjMX+kfByVq4xUnfvt47tMS5XeJJ4SZ4Stoqxqk2HEANdx9lOzyJgtjVq9oZF2h2
	 qpOshK1mtg5KtzSEoyJiAIT3M3WmNrxfQj5yQkIBGEIUNuMi/K4VcfKUdaSB3yQ8lPM5O
	 igGdYg/sali8oR9ZBMdH/33hyC8eemeAsANwAosB9eJw9PolCWjHUM4nT/KRIqWGI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
	b=T4QPtRrLMXGiQL6TDf/yi02rjKXqc6engLJLChrg3KxaKmOhYA6QszVo4jQgk/6Pnt+8
	 k7ADo8WSVNmAS5fXjIyGAJ1bB3nhwBxsWkpHGGTIZhnVB5JXQrpxN+gFP1ysuYRVu/i9C
	 tKXHAnyOBSMjMoq4Iy/WsT/ZOM0O4QTfBjJwXvz0yoh5bNsanA/bnf5B29akR5m4hqHu5
	 k7oQKVLgMj5sEtvetiOznkdg+cJ68q6OO1jRbBeWa2kKvW2DcetkWjuyVzScUf5hDM1sX
	 qeKU77HgCJpefyB1gZt43IsizyxomS/XRgIQO+Ds3MfzPslFHIMWw0b4IKc54C1zlFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=S+RDI3C+;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729AF606A32D
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=S+RDI3C+
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b877050391so355448a91.0
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 04:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796820061; x=1797424861; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=S+RDI3C+SwofBZ9aSNb4mTKCZ1AtzZ6NWI6Fo+eeVYupcWD0//OqhPSP6MxwdmL7Er
         dWqnyrTT5ZHoLAaEW4XJbeK2U6LdF71Iq53hXLr4Ljn0OuK9DfN9tNaFN/SXIA6GHGyd
         pcxGjIgzB0oCEyOMxCqm/FoJFEhc+SN0wVv3KUVQnWdmOnljOh7/7i8n+U+RKA3RqlSv
         tggDKn7Uxo5joYLVAa6HRwJDzmDOsOIMRGtAciSAC/jiiS8TVISGDF3wp4pkJKbhXrZt
         8tpY2kDXxcCuLI9OxHU5D/1UaiAf+llgYEYaKVqwZoQOoyIfY/rzxohrSRXLFkDILhjH
         Jt6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820061; x=1797424861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zh93GE4D8PdrMX9ja3iBjjI2NugYSfKDY1k48nJDOJs=;
        b=J4NPWYiZnml2l69MedqIOneRH/xmquK2aGIu0Cj0k9hJSHIaz0S8qo8WnNfnd4rliI
         LI+eEopIO/2NaXFT0R8y6TfO8qGKFqNW+lsbTNfdRQ7AAWLupLpeQtyteIvRKTSFpayb
         V4+Rr6+NJK+vp24zUt8wPK4xvjuNk8MiHwcabkkorvyJ1IMNpdZGRF3Lllkjuu3QHqqd
         HTPoYwbvPfKERZdTScUP6ez30+v8SynP1OEgoxiCfZ6u8g5bealW6ks42BIu0vUQqzy4
         t+d3W100wAghzZ0bAl84A9zKQKcbNtvtNxLS8Q8jySMeXwHPu8m29GRJKyH47FPOhR3G
         Xo3A==
X-Forwarded-Encrypted: i=1; AL+hErEsJUfoIYYrI6N38UuqQ+BR5y2m4WS5HVagwDucKW2JCuchcw4a39sRfVdWobdn2P+ekQMH/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/fQtItVYVSLYwoNtwA/YiTJ/bNBRTL3OTLXt3favWokg4LhmL
	cF+P2bzo4BU0UF/Zm4fHURQtGoJnn4dJipBIA9jv7Y7fvBIAtDVHNlX6LWU1jHiAPhuPtcd0iLQ
	h8WnxtktL785mQQB0IuGFJ0K5gwLX+x63L8Np4LL33aK9EtodRfLi
X-Gm-Gg: AZFdTZcpLSmhWNb0wi2UUYisar8XHFiJqqbqxnWBVbBonh0JtE246jkLC1AcCkeDpFr
	Feb94yz21eGNQgF+vW9r3QHHfQIiArIJSjVN/oVz4nFfWW8/kwq5djY/G3G+ktF6fqwkyS3HLTz
	ZYBRZH7SH5IEqAIJlIFIjg5VOr318GdqgG8hiw2zwki2mWNdrr6MGNY4NhsMuA/6pzN4rxrvRzr
	Okpp+Y7z0X8Tim8H5iKV/7rolNcRwHw1MFIBSc5VViKsQGhYSpdd192VXNq1/0xhyNofZOtXuPW
	8HkrggKPJEOJ/Iha6ZoGb+nl6t+AVTIMV7aGyQtEHS8W3BUDth1v5JHCqZD8JPY9alRHoRnbiKu
	IyeQJFTKRCMAayFmqZFg2sPH71gY=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b86f39c54bmr2050616a91.35.1796820060716;
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87147d00bsm649607a91.1.2026.12.09.04.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:41:00 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec 2/2] selftests: net: test the truesize of IP-TFS inner packets
Date: Wed,  9 Dec 2026 04:41:00 -0800
Message-ID: <17b1c02c-77c7-4653-a58e-398dd18ca195@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axkqOPPpBt__wtZ2@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net> <94fca5ab-9c06-4319-8e48-ce3a4f5545ec@mid.andrii.net> <axkqOPPpBt__wtZ2@gauss4>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 11:15:20AM +0100, Steffen Klassert wrote:
> Do we really need this just for a truesize check? I don't mind
> having a IPTFS selftest, but it should cover more than this then.

Fair point. Please drop 2/2 and take 1/2 on its own; the fix does not
depend on the test. If you would rather have 1/2 resent alone, I will
do that.

Instead I will work on an IP-TFS selftest for ipsec-next that covers
the subsystem as a whole: SA setup, aggregation and fragmentation of
inner packets on output, reassembly and the reorder window on input,
with the receive-side accounting of 2/2 as one case among the rest.
It would configure the SAs with ip xfrm once the iproute2 IP-TFS
support [1] is in, rather than with a helper of its own.

[1] https://lore.kernel.org/netdev/b5e4c6c6-66cf-40d2-b62f-08806661ba0b@mid.andrii.net/

Andrii Tereshchenko
