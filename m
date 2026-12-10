Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901823;
	b=bvvkBJRG+aWP7r+vqLKWMPnASj35f7XyPfIv2UlogiTe3kIR8aDWnQTO41Yhfi2D4pzd
	 hl2stFhBQ5dCQEblr+75W+scjvEFMkdTtObh2yeFhAHRw8a5nGqpH4swA777uaZYsmHAP
	 K031/6Wq+nFUiTpnsqq5LUxOKlmJNEQfASd0MQ3I3ezbASFtm9AYgF1ToIS4rT2968hgl
	 vot+KmktZcCMQGKkO5B/KD+d2VCAioRUV2lvOGomXAxcXdTddaka2lGOjepe3km6K0XMh
	 vGUA76rDiQoe2zJsSpSrlcV/8Gx3fBZ1YBRejrLV/c6hLAHo3gLDyu62FOyXtgWhbqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
	b=iJlAdAQbOwDvCsIbsjCo44M01nKPH4knFEfrYDPJ85745pza6zD1MXmDJOd6GbqLjKwf
	 +f4FWW779gg73CxAHTFTzJY4WGqauU61xgkVpRiKzbaFyL3Q+IXcxfPcCuKHOoU9UQXUL
	 LIPxVBOscmeCUKN6NSI8a4PlPdTJ5rGCNCujLuGAxQuZYEDEX0OYkzIxNO2J7zGnKLCUP
	 GqFSIE/6ZwZ9fd9p3Yxxg3EQW5XbENl7ZF7zNmSlX8oBEgndIbfN/c5lxo9TMlg9LN4wt
	 SxDwPJFcrRTs7tJkY/uK2tWQAw/flCc8n74goIjR3s9aeEHNTw+85EfYGxshls8ditg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=c6hJ+AYt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7321606A692
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7321606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=c6hJ+AYt
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c553eed3da8so251466466b.1
        for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 03:23:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901821; cv=none;
        d=google.com; s=arc-20260327;
        b=oq2Drmyh27jkq8bykTnm/OKe/8ABk65Jmm3mVXIKMigsLdzDaIBaVZG/+DS7Jr7TXg
         rvCwY8CfvhYjm2/v45TanQnQIIrJTr5+LdLWVXUOcjASw9YawiouFtKWExVmqHt3K2nY
         GQExP9IctF5leTCYD2SWA9hfdQ6sxO+tJ4Wkk87m7c9s51MVfBNUOGe386wlx9CF+XuP
         NGMHpq+Ku6hplTT1XHgBAfY/lwrUEyXXYgi0Y7hRibn8iq83t1uco47JkAS1eVLBtTUV
         m8Vv/uDqRB2u8clQFn13rB+L8SmmjciwBKTYaYEIn/6T3SYL6fWh1TNxohdQKb7B7QlG
         go9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        fh=6NU0rbgG7M/C9NXEy7lMXH9AJfMewP4JMP2WoWxsg1U=;
        b=DcVsYzve4KcbzYD9mhv0Xy/svk4NgiSlkIrQd5+ruNyhEY1CoeXXSZnbLbZo6dYu7E
         UnJ2332M8yI1U3TMkHvOSfnLw76wT4PN6gV+Kzif8zmcYjabhH3GnSk+0/rL2zDb5Cj/
         rpTqHy5MOy0F6yCix1rB4nwKzb14t7EO1ND9vF1XDJC7MqAiGxTDf9S3od7+j4aM6wZF
         2/rBttPisTV/RYDYXz0SRQ0L/3cVAAlJxx+F83M3AdJ20QoZwwww85dbD8j5lywJOu0K
         P3DFGjGrq4QGUCrBqguNjW+AXttwCMLGUGukh2uWB9Unu+OKYGekqnrvEsThE8wzK2ws
         qXUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796901821; x=1797506621; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=c6hJ+AYtpkI3ElH2WpUb/SpgYs6k38h2MAjoRxZWkfFM8cVBOy/mUrGQg8dRoMFviI
         PojXH+82A9r6Ux4I/3sIbbJ0wp4sQI3C60/LCDnaCE0T+uP8rDf3b9EGfJJ6N+6Qhp7+
         2VGybPRFzf14q94FUdD0Kdnlw5kJfgwWNSmG53PER+SAoVboAheg8HyxrYiGoSsEluIE
         byqkPjwbCEYo153UclefuG28MtCAIX8ZY9SUe0LXs94NWNfKiwg3D3GLSQsEUok1mKlV
         aYyI6/Olt6m6Ijjnm/jqWnRGv27DliPb+0ThdQjuURcLmDp3j8ZlfOPUKtBaM0ka6bU9
         JhWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901821; x=1797506621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wjx2NhL31uLxuKRI5KG6ksFkbrBiTCgLh3yc324aHFI=;
        b=t8ZopJIk9CLWt51GN8WOd+muPnrh9iXJReVLkkzZB7Z+ruX36INk4OFXxhdHOoUmRR
         s0qXwiNxRdpVjifIzrh5DB0zSeDAtkBHcy8zRh8jJp5adM1gwk3pXI0eJautgCSPnFhJ
         eFtT7qKYfICS2wE3trF90cI80/g8iljlGg5nAS6uIipAASMbSoFf/2qI29xpU23sdpOU
         LawEwt9RpA9r2pRCEssQwsAnEeUmyn/nOsdpErLDve7iy2Hl8qo2uYGd8oOxaN6Mxdk5
         yMkuXU3xXBolxyLmS2TFO6/oqTQIKMnWp/qLwK05DjPBRI0tPRmwQxQ1Tmo3W5uUoXVg
         c3Iw==
X-Forwarded-Encrypted: i=1; AL+hErFJrnLAcjAfM2WgFq6OPP2EznFQR09OrzPwdyz822xsiEB/NDFTyIbAnfp26eMnhiBOXtqtZQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8U/VCkrmMTvU9Ycs1zwY/s6deZz8/EvUFxCBra8RwjYjUzGVT+
	yvOU6HkdwVMukRvO66oz+m+rS1Hk/cmB68vGnYMA9Uoc9IStKcWK+Goxhbg7zVn80cckuNcVEU8
	dWgC83a2tVWob65TNUrPZ5JEznO0dyPZGwhlOnrTiYA==
X-Gm-Gg: AZFdTZcwAwwja+j/9Bd6o9Pb/mbraFruaXGmr02vIiM5rm4HarJA2UM+/Z9De7FXfFe
	ZENZb/yBWx2FwCovtfKECGn0Vo86HwRRMLZ3CRjf/XG4tYVZUJWtYYri6KCBsTrTagCqPV5P8BV
	bAar9fKWL7MSE1bdW+4aVdi697GRZ/pE14I50un7iojK6/gqfJbRPPTUlvJ5fhTLvkU6Hy5OHx1
	ZhoVYuFJh9+tLQAjwp2wRgNTqKxvQg8D9h0BF+qlqc8KlmUoUhTCe+VJlQMJTOsfRW285RjQXNJ
	Upk2lT69GQZxVSO8yeQjRWHyyA4+tdqisuy/s7JnZtzNSIDUd0OPCe/bc3GHEgKPoA4D2fVZIE4
	vVtZQM8TP16pR1IDO16CVyL9xPTNvBqn5YBY=
X-Received: by 2002:a17:907:2d87:b0:c55:83d9:9817 with SMTP id
 a640c23a62f3a-c55965d5910mr387066166b.9.1796901821062; Thu, 10 Dec 2026
 03:23:41 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207141707.927138-1-rmustafin@cloudlinux.com> <179689067351.3148.33244166449591959@kernel.org>
In-Reply-To: <179689067351.3148.33244166449591959@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 10 Dec 2026 18:23:30 +0700
X-Gm-Features: Aa3M54p7-HH3h_6ltbylAQBnO7YOeBJwojTUnhTSDlU6qVDPOb8iNVLDMNbyc1c
Message-ID: <CAG6=z5tduTROp8JKLMB6PGEtz1Kazq-9B2opPj9AEutiajtQ9A@mail.gmail.com>
Subject: Re: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 3:17 PM <netdev-bot+sashiko@kernel.org> wrote:
> > - if (toobig && xfrm6_local_dontfrag(sk)) {
> > + if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
> > xfrm6_local_rxpmtu(skb, mtu);
>
> Can this hand the outer tunnel endpoint address to the socket that sent
> the inner frame?

This is pre-existing. Before commit 1620c88887b1 ("xfrm: Fix the usage
of skb->sk") this condition used skb->sk, and this patch restores that.
The outer address comes from xfrm6_local_rxpmtu(), which this patch
does not change.

> [ ... ]
> Another option is to take the DONTFRAG/rxpmtu path only when
> sk == skb_to_full_sk(skb), or at least only when both are in the same
> netns.

Steffen, taking this path only when sk == skb_to_full_sk(skb) would
avoid the outer address. The ip6_tunnel case from the v1 review would
then get EMSGSIZE with the inner address, instead of the path MTU
report with the outer one. Should this go into this patch or into a
separate one?

> > - } else if (!skb->ignore_df && toobig && sk) {
> > + } else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
> > xfrm_local_error(skb, mtu);
>
> Is the fix complete? The IP-TFS too big check seems to have the same
> mismatch between the sk argument and skb->sk.
> [ ... ]
> Could iptfs_is_too_big() be gated on skb_to_full_sk(skb) in the same
> way? Alternatively, xfrm_local_error() could use skb_to_full_sk(skb)
> and return on NULL, which would stop the oops at both sites.

IP-TFS has its own output path, which this patch does not reach. It is
fixed in a separate patch with its own Fixes tag and Cc stable:
https://lore.kernel.org/all/20261127142550.66326-1-rmustafin@cloudlinux.com/

An early return in xfrm_local_error() stops the oops, but the frame is
dropped without any error. Gating the caller on skb_to_full_sk(skb)
lets a forwarded frame get the ICMP error instead.

Br,
Rustam
