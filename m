Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845578;
	b=Jg6yArxpV5ErKt9XDOj3THWEBJtdu4ruhw4k1voHUpnuEUbEEfPDLCAhvEBWZ25gpweG
	 PsTskyEQb6O2KKwS8mGa2Ety2Pj2SaeukB/x1zCmO2127Acf/g6OUyFAkNmJsvgwRfZkZ
	 KN4SxCp+ycnCm4Vlogu3BYhbzYQsgHBjAdzcQ3qUpVcaiBi8k15BLdEdwSAlT9ZPCizkD
	 ttpSEUgEGoAepu7Ss+mkSTBz/Pfjua4gyEkrl5DGbtAohwnq3+Zyc7A6t3X99F2nUEf38
	 mrl8YCnAQXD/BJnLDJa3x/6dFHD4oSsZDz0l0e2Jz/h4e+SRLD2cA9cYdOPVbSOAJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845578;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
	b=C3bs8icY7o8qJA8m2ohUY+4OQkqBi48QQTcBXjimbWB/+qLlqEb9WlQuudkNrz0jX7JB
	 VBi5AKQ5Xb35BF6PYmBXT1Og7f28fK85dp25rqy/0pOMsnuo7HQ8YKunhTHYJ5TIABMqj
	 r0QKURe1nTGBbRtSFoJgq8nTZUVbVtgQPIhsq4l4B2YXaBcQ0OGcDuGCywhemLnz4wprg
	 l7WYSdvvgsGJRM+XtT0X4MSE+ChY7eFpNYXqKwErDBC0Gad4AdEYdoM3YRZX0kAO5Lc7t
	 1bMbp6BvKTaVBq4lQYK//xFnHjt/u4nrk6uIEFq2B+q/wTAEhguBZwZ8lF+JjsKPePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FjgKxMYl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0D2606A332
	for <ipsec@lists.linux.dev>; Mon, 21 Dec 2026 09:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FjgKxMYl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797845576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
	b=FjgKxMYlN5VIxS78iRJWlRTTMgD7WfD/0RTaftqqZHXjbVVywU188FD+wzOhWdED111Z6O
	znjSkGnbillIJDm17Or3FOwQ9a61ITc6G09lnmP5j1gXskFyQkSMAe9DVd4higIo/opgTZ
	70eyyzCpLrULSkMw7mm2cUwVYvEmv+4=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-240-ervPz-YgOLCOgO4kw_Dd5A-1; Mon, 21 Dec 2026 09:32:54 +0000
X-MC-Unique: ervPz-YgOLCOgO4kw_Dd5A-1
X-Mimecast-MFC-AGG-ID: ervPz-YgOLCOgO4kw_Dd5A_1797845573
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4efefd7bf4eso286807f8f.3
        for <ipsec@lists.linux.dev>; Mon, 21 Dec 2026 01:32:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845573; x=1798450373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fBKqsUMWtXHJq+Q5Fs3Ft6q1BFImlbYX0aEuRSXmyg=;
        b=AmDeHwx5DpJnCciCuBTglXZRyNnOufw9m89WXGZGmDKeyyMLl2RnI1Cprch8tXVcMi
         jotxNohyV6OzVZYeVBp9bTkd4zfgXVPbpEKrLfqPNSHWYt5ax+YH8mgYEePzo0Wyg3pu
         y15lLZaBn/c6zBeH98EK0ObHgGGdXwULpLcBXozwzdIRQ1EE8S8QlYN/ZE8wO4L53D1P
         MzIlXGE9ke5GT5RadFFvaMqFK+sSPDf6UaWzUJcajyvdmq16tbVbdqlfKsHAORwRGHWm
         CltpPxNVHnaCc+iMXOXihWUmtcZykxW/1ii8wHIEoOyaZcXteAMTrtL/6VwF0iyG6ECO
         I8PQ==
X-Gm-Message-State: AB4q+uGx/wAY+OvU9WhIhAL7uygW/WoEVAzUxXzk+MPvoBjv9Ek/kLPJ
	dVU9c6gCGvg9E/0gK7ha+4DRttNnJCx3278b12vJKnUtUglYlJxJ0pPYmNlUAsAUPAEoR40PLdJ
	ELpsLNDRrqZkpteprNGDQHhdjTCZ8loh1123ajIqLZ4dXpTjD/wb13w1x
X-Gm-Gg: AZFdTZcpXGdmHrWCHmxThYa4Vorlj0aiXA1Kt7xpHBNLEpAhACDWA2GaHyE2jfkSqPP
	sVYFaFq99IRtYS3tDfC9D0WoOjH8i3thw49RzuggT7Fq8zRwD99St8h73GNiAS4jY32m6HcF+aO
	QdASf/u8+yvCT7gczO7SBql6UGjZgtWi81FYu24HaeJJuME/bzfsWM+0CtBDYrc2tr7Zy3m8JE7
	J10h4oyLGTsYaYwgRPtml8AMmLqg2i3TNUx+j4c5SYpRkBR8spoIVCXJWb3BvQhchpdYo+A26H6
	ihy99hlANYk5KOftEEPzGHxn4a+D8efjHQ0vZGebMazYQdkDNJ/trfjQTFqdNafI6/AU/1JNbpu
	UjaAdGOL8+7lLOt0W48x6OS47R8WG3vgIGnyaY3Vmvmgrcv6DR82u5+OMzec7Kavr8LKwM8RfB4
	2XMIrusSJ+KYLT5M8h3vTJEPBxKfN7MRghKGJygWHTR1AV2yKc+1TThNU=
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr2848181f8f.16.1797845573173;
        Mon, 21 Dec 2026 01:32:53 -0800 (PST)
X-Received: by 2002:a5d:5f81:0:b0:4ef:deb3:1045 with SMTP id ffacd0b85a97d-4efdeb3134cmr2848133f8f.16.1797845572775;
        Mon, 21 Dec 2026 01:32:52 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm2945373f8f.31.2026.12.21.01.32.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:32:52 -0800 (PST)
Message-ID: <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
Date: Mon, 21 Dec 2026 10:32:50 +0100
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
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal
 to destination port
To: Enno Richter <enno@nerdworks.de>, netdev@vger.kernel.org
Cc: ipsec@lists.linux.dev, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, "David S . Miller"
 <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Simon Horman <horms@kernel.org>,
 David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Antony Antony <antony.antony@secunet.com>,
 Mark Gray <mark.d.gray@redhat.com>, Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
 Beniamino Galvani <b.galvani@gmail.com>,
 "John W . Linville" <linville@tuxdriver.com>
References: <20261220053559.16002-1-enno@nerdworks.de>
 <20261220053559.16002-3-enno@nerdworks.de>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261220053559.16002-3-enno@nerdworks.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G-Jo6vMC18Y-ZYV76lL0GW9kygcZU-6-NNSEaBNEfq0_1797845573
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 06:35, Enno Richter wrote:
> Unlike VXLAN (which defaults to ip_local_port_range), Geneve defaults to
> port_min=1, port_max=USHRT_MAX and therefore hashes 1 in 65,534 flows to
> an outer UDP source port equal to its destination port (6081).
> 
> When Geneve is protected by transport-mode IPsec with bidirectional port
> selectors (e.g. OVS ovs-monitor-ipsec + Libreswan with equal-priority
> leftprotoport=udp/6081 and rightprotoport=udp/6081 connections), packets
> with sport == dport == 6081 match both directional XFRM policies. Across
> all four possible equal-priority policy orderings on a peer pair, at least
> one direction drops every packet of that flow on the receiver with
> XfrmInTmplMismatch and UDP_MIB_INERRORS.
> 
> Avoid emitting sport == tp_dst whenever the effective port range contains
> more than one port by deterministically advancing to the next port in
> range, preserving per-flow hashing and packet ordering.
> IFLA_GENEVE_PORT_RANGE,
> Fixes: e305ac6cf5a1 ("geneve: Add support to collect tunnel metadata.")
> Fixes: 8ed66f0e8235 ("geneve: implement support for IPv6-based tunnels")
> Signed-off-by: Enno Richter <enno@nerdworks.de>
A couple of questions here:

- On top of this patch, is patch 1/2 still required to address your use case?
It looks like that the problematic sport/dport pair will never be picked with
this patch.

- Do I read correctly, or setting a tighter geneve configuration would avoid
the issue, too? That could be done by supporting  IFLA_GENEVE_PORT_RANGE with
iproute2, or switching to ynl to configure the geneve tunnel.

/P
