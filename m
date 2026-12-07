Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653244;
	b=LzllQA8QprXDKQZ0Wji2lF5t/AD+sB2l2t0YPE876n7wa8Kil4R3CZDCDG5QMKzm7f+q
	 VOBDmL/VrfIzXEkBxAaMmYKQ9Q+TRptVZiJzLzP3sXqmvIAwwBtN89NumvjzaNQfIOR6y
	 N0h1Okr6bSJAY7DaFQJdm7RNgVAez7mTQvoEk5NaYAyF7mjclr4UUnzgkUzvvp7JAaHYQ
	 ozuYWhBTBJrCDKFp2axvhxo5HZ4tpJS7EFvUFdFNY0ntSCV7w9CUdzxGpODZG7FN7eB8p
	 5K498Mj8CuwNsn1G5oqCuyCLsOupBHseO9xu/pjnXYHxJAnsQYkCEeBf7H5OgPgO9tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
	b=zuz4bI/+KCHSIWf9DnxLhPCFaYAgH4iTKScHeoSYer67PJFxhv14G9zYnpV/1UkEpaG6
	 YwTYWUveStz09dq3GReFAr2YwXjhM0AWJr3my9x9T+PcWEz7Vdd+i1g6iKbBjYJGA06p+
	 lXxqNEq4+oqNA3fwB9tyPTBINbK2rO5asxHUZLY3fsbqwp3aASvCcrxj67JqIt1WDqVIQ
	 J0paxEYAV9iyrq+PC3QMuNQyuKzn+DHWFnmUALHFBvBAeZ6M9Q8wIuWTychikEYBDIAMa
	 eY6WHrqJFO0EvtMEiBIlgoWRvpUZv74SfQBbvcGZEBU4Fg3DXRSDLi2IXYb3DrVG++w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FyuT2UpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5690606A322
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5690606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=FyuT2UpR
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525b413cceso545076966b.1
        for <ipsec@lists.linux.dev>; Mon, 07 Dec 2026 06:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653242; cv=none;
        d=google.com; s=arc-20260327;
        b=FgZOU54HGuGNl4WxYTtTS0mY8sWnG4yx9i6PoZ2zR0tPRDqNeRP+OGJd+X3ddJUnVY
         llb6qMmslhTimqSK5dMSWTUZRZvecknXnpw5FTOwPVIHH7ng2YOj5XLoYOJrNcVicPvl
         blzQl/v0FagC5F7JXyVW9kWPhqcj07y+CujM3XWlDrsZS8hVvFZNONTQnT48SdV4WM58
         cRMB+FuM6rlgKzis1i31OBRDIH+Pl2TWh2kP6EcARgzcP4oVuk35BcbMAn853e9TIrbW
         hhhXRaY48pIu7QzW15G/VNojPgHmiszsq1+YpyKLnSI+HzCmXROh2JR4yJV1CxYo9g4C
         EiVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        fh=xHCZEfIMMmWXolFiT9HB7OLEP4ONt9slXyOH/+OFqRM=;
        b=RUYr76z//8yXIn3YD5MwOGEIyWmUaQZVCAoMJGVHA7mUJZQ/1QZIeOSqzTl5UvbWb3
         qlKiCLwtXFg6VNKwVKEp3n/r+IodCX88GzDyyIsyA23mg4mMCyn0Ilz9AreHduECGa/D
         K0bdx97LKNx6jLwBaFqD3i9c5Ojpq3u1tbdRaWkJwr1J5uEV3/Dlg56zST2TENtfkHOv
         4wM+ECQmwHZxdGAutWIDOwlTk5UhtRSfQ51Nok17EEHjNu6yVRIgQmsBzxt6Vr471Nbs
         /2wdIdoWkUxB+kXHUp8D+FYUBDz1Fjn0Z4wkaujnCkhWzN8yMhFX3sGm1Aioo3T1Ztzg
         pRlQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653242; x=1797258042; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=FyuT2UpRoAlu9KKe6cVTfe/CfR6dWdWNv/MaEh+yOELCG0v25pTvLEySxWCC8uR6yg
         BOcd8aNj4Y6dwfMQCt0xlADGwk5tq91vPrzzUWwiyL3GWYtTm16mnQsACm3L09+CrmSS
         WXjzSSKwuZX2TnyQB8KSVVUQpBRz+qmwlyoA8fk2pjwm/8AVNlz4iY4+vIzjzCeSjUv2
         3uJ8uaTeINgU24TwD941ifdtL2WFKSS0OrPil3HY3stGAEAw1bDbhflIQMbaceuWGR7W
         BKA/LIAEqfGfs/MYjXnc0OYYigMNJPv4Ul78IYDR2ChqUSzcNfj6B489nRLeu7lnJDe9
         GGPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653242; x=1797258042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=GIS7MwXHRD3uPNYO+rDB+Ipa1ojR1Cy2Ey2oqJ0PFFTcn5fhEkeTUWl3C4/mfD1BbV
         5c8G4PhBsUHKa5ilf1Ol/KQGuWAqbsmYEpJ+IgQ0/zKysnwlUnRXMdAM2d9L1ZQwfbiI
         06/jaza/KjnXx92ysB3RTxdcI6BZbjXPkXdCiJGDSZnTyn0xM/dMcuPYmYfD4SEPYXES
         pgv+mU0NaSn38i+7YDl98EkMrcL1Qt2kGNYC4ykzyrVwz8acsAyrw9d/+5Ca3Mz9jWum
         MXAkXjDbk+3HSaCJmgrXU7WRlq1qFPtUlNb5hCkwEIsJJBAbqleeh7tO8wQ4MP1uq2pn
         6BNw==
X-Forwarded-Encrypted: i=1; AL+hErFbIRJwmsLUKGqqsMFkWC1Fi7mYWzTaRutjD+ODmiLzZy81Hjnb4owo8Iu92duYjKaIAaToSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8/Km2wZXiRv27c/fPuIWRLa+xW6OXWGdMoBacPj2mIRrbMAplI
	DL3QhKIzAwY5n0x5ys6JOjfIIMQhX6rDFQsZLFk0CaruTtWm9VUPWl0Tw7xTEBnTikYI4rY8515
	r1q35awrm0CMHkuQi2z3wwpBU3JkvZdKIFJ3z5Gr3OQ==
X-Gm-Gg: AZFdTZeYJsVWKemGJDLI/shHPBkkvwNnirsaFu8xMQLyoRTynCJ7PIOdEYUmSdp8kFt
	VPM+2wnTsA5zYmIwzzS4/1SzSUL5uKYx0sAyaSG8mXpcrTnsdBtLH1zkN/KPtXkrHUOy39Pyg/C
	v+vNOdZEOFxKHh6V0Jik3c1HeOIL9wndinXJoqyrw8UHR9aY1mnjhYAapDbVCgkYuqfp7T7d/V6
	nGTB411jqZ57iyrIqfCzQouAuBkki/ZGKq7f0YuksUVIZxZ0pU90GqbgMip6iiz038jL9eLsGbF
	HgXJngjElAwO9IWRNFJ1H/QPQgo1ALjfxgXanNmorEMeQ+O58mqcxISJq8ZCOo49iHx1elLCP0S
	h7veFMkQd77PiseRb+f5NBkXJn/qE13AY3O4=
X-Received: by 2002:a17:907:9603:b0:c51:f967:649c with SMTP id
 a640c23a62f3a-c52624e2ae8mr744167666b.8.1796653242237; Mon, 07 Dec 2026
 06:20:42 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104236.4179425-1-rmustafin@cloudlinux.com>
 <179551712630.3135.52212996809224784@kernel.org> <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
 <axZykZJDCR2qwSGp@gauss4>
In-Reply-To: <axZykZJDCR2qwSGp@gauss4>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 7 Dec 2026 21:20:30 +0700
X-Gm-Features: Aa3M54p7qfUDGfUOxN-BdcnZLktbFnPjNbZwDu1QJ1oe8GsNGU4Ek2v-KwvbuW8
Message-ID: <CAG6=z5t3qqUdcQLu0sf6gHLV+4bXHQJGJvGn7rU_f7iFoWpaSg@mail.gmail.com>
Subject: Re: [PATCH ipsec v2] xfrm: use the frame's own socket in the too big checks
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: netdev-bot+sashiko@kernel.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 3:47 PM Steffen Klassert
<steffen.klassert@secunet.com> wrote:
>
> This one was removed from the ipsec patchwork with 'changes requested'
> before your reply. Please resend it, so we can track it properly.

Resent as v3, with how the bug was found added to the commit message:
https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/

Br,
Rustam
