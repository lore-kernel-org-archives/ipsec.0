Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439691;
	b=yp4eXV/1Lhjgcy7w9OIbiLseR1tXi0WwtLx/VrGl+429zcFk32iBWCYntp2qx6lMTbKH
	 M7TOIvNG4f6vvl1Cj7ajNI3Ip9AazammjNrkucf+Ujr7q/Qq897ifNHuRlz27AfsuZuQ4
	 /rbGqVkrE9yCDQ+9B2nYl0TilE8fX0CHAEx+qU2e4wW8SB9+fpIOJOIoJYNdPuklnCR92
	 ymH0AKCccQpVYVP6nPPgNtGyCLZsbOToGzxnW583pAdWa1uJlEMEsOUBrdWjdoS6d75sR
	 1GnQf++m0l5Vfg9MzTTj9vehJYs4PTBVxaoM+/QWBvjW5/urUCN0Sp3j83jMO+aZLTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
	b=mGfT6YM+FiqgEj5SxstiUfLZmnrIpUJQ0TrqVST9xnWaHb4gzBbcguzhJxZS38+F0V4I
	 s1Q5XAD6Rlvihb1rNSqIgEQ+rY2aIkyPOC1X0Rx45NruAFBlVZrtY0KLCiH27H6RhJepJ
	 CgEXSiA921+TvZJjFarRORDtkwOW34UVuLfraNGJtvaAa7ueKza1j9v6pXdTB66Wr9+sX
	 nUKPaXtgHEDimxJkKCpBj7699/y3zWqsKz7kWl4iv907CILcoRirQxVQ8hRNjSSIGfw2d
	 57sBELNFijOmQ+P4x0awpMuPt23Z+aAfjs799vAtHn09ih7QlACMbg/qUWgQfAOCp4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=L5c1VR7l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC63606A321
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 16:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC63606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=L5c1VR7l
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso320705266b.2
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 08:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439689; cv=none;
        d=google.com; s=arc-20260327;
        b=KSIThs1d0ZSSUHmta+8cJeWUjUxPyKs2LtfLjax5accQjJIt4+i6IwuJL2PdcDX7GV
         jd8G4uRd+Fgflt+o14RhKHtnAQvcLIQyngdw6iIu6H61gsTJwWIxBNuawOHfMSTtwPZd
         HPGNHoAF7k3xxOfXzSyTOZF8CAAS095tTgVLLAZGKN1WC60qrpHzfS88Kp6TjubmNtE5
         8NMXCLFnSbJvMXDknqGMiusk4HRxRWgpzebLfq9uVXeqSKroNL8SLUAg++OHgwUItx3y
         suL2xCKByuhW1V77HI+5QLbWdOH0DGoNloDkDFaZYQfAc13iNVXF/bEBw1vQ1M/ISPh+
         HR2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        fh=ZlIx5MHBqcdj0MuohU8cUY3bjTZgKsGbx8x31tzkJAA=;
        b=gIE/Krt1O8NsuhthGfd0+YceKW2fMOBkFgSIrYHIhRCUPC1VlsidzH3ZHyalb6/kqb
         kzi/AqxiihWu0xECOOCUrMFHWfR9TnvrA83i/xyzmBuck0gN6WK5X7+eGr6hdP9L1Tp3
         mlOD11JXf/gEPwS+bj+61K724VDw6Vea1szpNBzg0+dg1H/V7ghFX9PwWCu5XZlsFv/+
         Pm4MzzhYY1DPqKcOurvX9DXAf7kabWwkrzZfG5PoRwI67sOfT3Wb/2PNcElsrbc35Dq1
         iPgK09VvKpapo3Kea5ae4KY5cYbmsFAU5TCHtRO4S3jN4UdQqgYKXSSaurcflabL/2tV
         +BUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797439689; x=1798044489; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=L5c1VR7lxxrY7SZ2P9Ko0V0Gs2LZNdhVCW+Z11w5pgp0baEFw+88srReIgvLsv5WSt
         j71IaXQQrRwgvV8yIgWv2szXXdeHszPVXnw0CNW3k5ii2Wx+Vw0D/UBYx0BFWcTrhcYA
         /eeD66w9OlPPeNPZJJS27Yf1FWnvI0oGYuF0V7RQBwNeb8Wq1C04x93pV0SSOa6tY9Jm
         QJRUfUzMUdZ4mNQuWN8+m+xN2jjHKKEsfnoXqEdJ5k6GVyxS9fGdLlxqJByoqClt1u0C
         a3MxPad7LBhf2vPA6Y/3dew5dA5AwhNcYbQW1K20vtrba0c0Im3ArHizB9GlhKzyGvBF
         XtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439689; x=1798044489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2l/Ta+DkXF1Mkz0K79qdfVOpQGP8k6BEJj/YNqteGqU=;
        b=gcN1WTFlXgapmur/ZhUH8J3UA/YKTu9A+6FxJv5LGUXZdWzSNSYGbsDFeR9Zh8LZtv
         k5xsezY/V1NzNIUppankOnWAOFltNZv42tEcGuCz9UuAPfuMge7T/I9bq6T3PXKh0k+y
         a1rmktn8dNzFV//5Id8eW9Bx662lel5mwvLBleCvEvMYhpIqCYYZ1K3/BI6J09JPQu3Z
         siBX8NbMHj5yFMWgxQS4VOMdnAxAtceufPaukKtzonXr5OgUX6/aEgpHXP23Sb5GZupt
         egH1YaHdOn6dac+m/VCIYtDfg1tYCXOKdYQa1W9qMeNoMKsTBsO2X7xLaQpzrRLhExT8
         K5Gw==
X-Forwarded-Encrypted: i=1; AL+hErELWh1CiTwWPpj9cIkanU3OTKj8W6oTKAlyVjd9NoZu2oJloZaeVHAskHIcsqJ9QjGqt1354w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE+K8/RKQ8Ozik8/LXoiTZALjqdkkm9wCgxgqFnCzmoc88qotpc
	njW1dUNsBOiv9x0rDZ8OdQ13Gg4MmsSqGn1CkVmhT2sJqS0SCMQNMv6iyqMS/xPhtX7+1tFN6+e
	aUrvj+aeb9Y+L4SrMTlnq+4WyeBxhUUmYV6ntYX1qjg==
X-Gm-Gg: AZFdTZdGXmr3Wp8nItztRdIIELqR4Y+g1iNYObkowxrnCOH5eEDepBoV6kcuL0ybojX
	Bdp2pvvGfBktSQUf0rn1EP7OgxaArc7NnKCS8dzmnhLubbRWy1g4NZ8D3bWZ7T8x1b2VszrByA0
	Dkc6SNHp9rv+RMKo9LW5WjdeQraqTjf7V9ymqNPDoT2TOqG4X72RB9oLRRA0FfVr89sO8Ir2Tzr
	dxXrW16rcAMDTci7iYS9LZpOgTb6dpvw2kPpToiQ+t55Sdr28cSSwB4ZdIQDUDRx/rBMh6OhBzo
	98TkM8LaAbXbizvhidFhuqA+Aqwo9pusTUi8IYB4pjdk+/DiYW8BY9C0Ey91pqe0/0DTv5osRAB
	Drqne8PoBpkw5AzNxkjFcTc9Xg35+HB5r4yqu2x6l5n06si7Qhn3TX4gZjF2s58TqleFOHkMJ/N
	a2LPWqTbNlO3xw6ih/
X-Received: by 2002:a17:907:7b85:b0:c53:8d44:8acf with SMTP id
 a640c23a62f3a-c5675029b0dmr237664566b.27.1797439689467; Wed, 16 Dec 2026
 08:48:09 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com> <179743181323.3136.10687788406212516070@kernel.org>
In-Reply-To: <179743181323.3136.10687788406212516070@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Wed, 16 Dec 2026 23:47:57 +0700
X-Gm-Features: Aa3M54r_1I96tCiSjF3dDVOfHY6BRrDQVGVrPYTt46yNP89ZgJpZ3IkEhV8v0Tw
Message-ID: <CAG6=z5u4YS+yYdPZKgHA49iCtQ7sertAM7HgqBzFEcu9c9Pcew@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > -     if (toobig && xfrm6_local_dontfrag(sk)) {
> > +     if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
> >               xfrm6_local_rxpmtu(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: Medium]
> The v4 notes say that keying DONTFRAG on skb_to_full_sk(skb) alone could
> report the tunnel endpoint address to the sender. Doesn't
> xfrm6_tunnel_check_size(), on the same output path, still use that rule?
> [ ... ]
> If a segment is larger than the bundle's dst_mtu, the sender gets
> IPV6_PATHMTU with the vxlan outer daddr (the tunnel endpoint) and the
> outer xfrm MTU. Is this the same leak the patch says it closes?

This is pre-existing, and this patch does not change
xfrm6_tunnel_check_size(). A UDP_SEGMENT sender through vxlan gets the
same IPV6_PATHMTU with and without this patch. The commit message is
about the xfrm6_local_rxpmtu() call in __xfrm6_output(). The GSO case
needs a separate look.

> > -     } else if (!skb->ignore_df && toobig && sk) {
> > +     } else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
> >               xfrm_local_error(skb, mtu);
> >               kfree_skb(skb);
> >               return -EMSGSIZE;
>
> [Severity: High]
> Can the same oops still happen through IPTFS? The subject says this
> fixes "the too big checks", but only __xfrm6_output() changes.
> [ ... ]
> The v4 notes say this was raised in two earlier reviews. Would it be
> simpler to add a NULL check for skb->sk in xfrm_local_error() itself, or
> to add the same skb_to_full_sk(skb) check in iptfs_is_too_big()?

IP-TFS has its own output path. A separate patch adds the
skb_to_full_sk(skb) check to iptfs_is_too_big():
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

A NULL check in xfrm_local_error() would stop the oops, but a forwarded
frame would be dropped without an ICMP error.

> [Severity: Medium]
> The commit message says that before the patch "a local sender could get
> the tunnel endpoint address". When sk (the tunnel socket) differs from
> the frame's owner, the frame now reaches this xfrm_local_error() branch
> instead of the rxpmtu one. Can it leak the same address here?
> [ ... ]
> The v4 notes list this case as unchanged, but the commit log reads as if
> the leak is closed. Could the log say that this patch only closes the
> rxpmtu side of it?

The sentence is in the paragraph about xfrm6_local_rxpmtu() and covers
only that call. The outer address in xfrm6_local_error() is pre-existing
and listed in the notes: a UDP sender with MSG_MORE through vxlan gets
it with and without this patch.

Br,
Rustam
