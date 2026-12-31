Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703250;
	b=R21w8qOQKrfKw6dhyDSnVindKmzNlLrdTXOEAxc/g7ihxkKZf9SBPm2QnjyfSy4Dtkhy
	 UVixUSVPN8Jju9tgdxAyTz5vI3a/eI/y5MkHJS2MT2WvtD4PMZd/I3s1ZmNVmU0TRBlmt
	 1W0N6O0tL8PgzeoFshv5kBiTPHliRbwlc9sRjW2Kvs+8QZAB/gYSFc+KMisKCYLur8Rzr
	 MpIgo7lxAcUDL+KGJSB5QKiLKNWKoRJe91yngMzV1OqCYxQomqpEhghJVIoa0T2sdSijg
	 TOPKzwBp1+bHMppFQbDz8kdoJ09acd5TWtadflmGhbYvpWZ2lV3qxVMkNgyjqZSkPJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
	b=5p8fOC/fABpbO6ZvI33TB0X4M0vQa62z5L827XCihMFaXRYszN7GcXlbuvo29WBLXWvZ
	 oBJOZpIpqBvo3ZRF+4KuFa4f6arye/ur5oaCg3Ooh87vC7yN2sjXYSyqADsibhOGnClPf
	 mjpwrgrA/MvptNxeMUrmTdb9RVyPekhUipEHdkQ4vLiQTW1YOeF0kFd4E8/3f7RnORJ5/
	 X5c4lPnp+7VjRVF/3/rhbkhTAAAyME0PEH2sFOzU6IIoPrJb+DEmpU+oZIhqbkwmGTxGY
	 zTEKER5Jvi+rqsp1VoCwlyP5j7AK4tQNWZS1/WB0OMx7X6DSNcfLMBONd3jnj7QRTrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAKSumw0;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10999606A68A
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 07:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10999606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAKSumw0
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so10556351c88.1
        for <ipsec@lists.linux.dev>; Wed, 30 Dec 2026 23:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703249; x=1799308049; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
        b=GAKSumw0/f+27QgbDPSFwMDS48PtOjXBxCvPPZ6OUDM/evub+KYHVgk8inxDZxzh4s
         9lpvGPQ3OMrQUTw/WRH/7owwe4SukloP7bISt5TteI/K0g+gZk3J+0slZtVueU5JWLX5
         rKS98CKy030WdJz7yq+NGNc/TZWWWRjGQwOHlLmVsu8NTUr4ciUojmdoTCk/Rc0JWBUh
         pUb1Kj2+mZUgX9XATKm0c+h+dIlDQlG3uQHKdAFQ4wO4MKxDp16KqTVwoYeZtKXJwv1D
         PNX3Xi2gmg2fRND/bBJS7EKjAGokANfZRGDAzWj+UBpRSemZjrTHaKqmDDG2VgPGdtkO
         RtHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703249; x=1799308049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S5Re7WKG5mAWcvY6Xgs1lfctOIPbuPol7WZUuPz4rw=;
        b=oVWk6zSUBxvAX9HNOlilAyF4vDsEito26Gfroq8iBFDYjjhx7a5wXabNEK5f8v5mAm
         iGcqy6ajXBq1R9g3aTK1ItLhCRtwKjph6j6698Mv4vGX5cc2cn5cy7K2tCUUpgmOR212
         dFlcmQwBHgdjw1A8lDrKwdc+UHsdJs7kEFFAwYGnCe6LkKuIPuKAS+3E6AnEH3WDslr7
         JtVXc+tGlFGYRZcosixv9A5XIIuESJXipageJavcOn7fqNqBinwoRe/uVPM5BvVR7iC2
         GohFXj4uN2UGHJr3FnYiCb4aW0kzsXWZwQMWtcz2vBzWYL5RDbs8PvVdeq3zYSzR8ATe
         4m/Q==
X-Forwarded-Encrypted: i=1; AL+hErFYzfwpxdkglBSvVUDJ5JrQMQva5VVeCacvqqyGUp0wy4V29GlkoqWfIIECaWgMtNSsB/4E6Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHJdz02mvbWowrNzrJKdXG6E4EgU7aRbgn/HqNvgaI19dW74Oni
	SsGn4w3iZXauEAVeEN86nj8/J8Gg+gRSstQu86oQhOvJRTIYM3PTneA=
X-Gm-Gg: AZFdTZdm2aIzG7XdeF1+ZKqnd1x6BUkDKUitbL2km+EmS4P7zy3BfiDXhcD22dXOgRI
	nVM9A4pghRYjgM7Cg+BMJdRaSMkcz87in8qXOy7p7p1A/5cSz2tJL5JSP5EiM/ZhiU1oTxZSfPb
	MWllZ7faWvkNsG+SjWHUHGdNotw+1W9lKO6nkpLnKPC01sJrhx9eZYDkaii6n6ig6cN+dyOQzJm
	usTcY+p15M23ZXdbdTAylgXqAsfW0SrTZZCdoAim4dzU2mMMVJvQDhiEZeqK4EbQiEQlkyOshu/
	oaL8M7UhGeYEGQibuT94fS3RsdFqcVvGLhyklFi6dnU6nfnLCz3SztMy9WRq8KRmQ1Q+/NJ26o6
	HbvFNxKy2zmpjMPD+0i1KanIVzKzPidic/LL4s8m0O+pWeAGJEkEDtWXxyDfAHXag9Rwp8d847O
	KeGT15ZcRRbTM8LggnunDtAfOoJWqLhwOQqS6fcdG7MIgDZ0GyPvBXSX4fSC54HYfudgDbmJ8kl
	w0X2HRCPoIgj5hGqE6q55FaGD/P9lHASpslT4Pkc7bxvlWqmor0uwMGGFqb2JSb5HPXPiMEyxAS
	qaLNwRgql5ihKXJGtyk2icsgiiJbFcAcmpSiuAGsvCKCZRef7R3+uMT4qrIVEaMeyp/0/lSWdNK
	qX6g19IE/14dD
X-Received: by 2002:a05:7022:b151:20b0:1c3:439b:ba4d with SMTP id a92af1059eb24-1c9ba353ee7mr27079456c88.30.1798703249021;
        Wed, 30 Dec 2026 23:47:29 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm105249297c88.1.2026.12.30.23.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:28 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: limit recursion in esp4_gso_segment() and esp6_gso_segment()
Date: Thu, 31 Dec 2026 16:47:21 +0900
Message-ID: <20261231074722.2740603-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179853211868.2435140.3532076876822866228@kernel.org>
References: <179853211868.2435140.3532076876822866228@kernel.org>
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

> Can a single nested ESP header still crash the kernel with this check in
> place?

Yes. I built it and one nested header still hits the BUG() in __skb_pull()
with this patch applied. The IPv6 extension header case from the end of the
review crashes as well, without any nested ESP header.

v2 rejects any second ESP header instead of limiting the depth, so ESP no
longer uses the shared recursion counter, and the SPI is only compared for
the header added by the xfrm output path. A second patch adds the length
check before the pull in both BEET handlers.

pw-bot: cr
