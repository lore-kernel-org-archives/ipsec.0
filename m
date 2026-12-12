Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093047;
	b=JhFNrFDj4JN4V4kzXqzw6oWR+hcz07NVGTwdp+XKH3Gg5SgbFwkp8LjFyCwwmEOzZtfa
	 RoSsNIPTg6Nqp1jFV9GxS9982wYMWzzUsB3get3Eig9IupjcQVJXl+nCAPvmmWMhxw/mR
	 RfgcbgvzuqLmxtkn4CsCMWYcfOBlJKO8Lu3dN+J4yUrEGXeSWthPbJYkFJjQbkJqLVWFo
	 mbLxGDFrx80sT4kPC7eTdQnTMu1h2x3GcE5KvThD3a6MlWXnfKcIi4+3xX1W5CMmp6l+p
	 q975zR3GZOKDQjLEXYo3Z+sRgBfxTvCUBYfSbz1rri4MuN/DAJSSp7o+jhK2PuQhkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
	b=16tb9rJWIlHZf9fqJu/TxQT0Ak1sDCqBdRmteQLW7Z5GmgOlW9/hr/xzOGigw/VWDunz
	 WutOmSJEmgyVFfHInlPeAXbQD7LjCHC3pVz7pXG8qO7eGbSC2YldYDVrzZ11b+dQ9e7NK
	 LIPrinkcHraPJmfPWW/iajY2rJ4LIZ2JtIMMaEf9pZ2xffD/e7h9/Ilk/Uo3nlyzOZoei
	 IJj7gd6/fdeifVIccWeF8XRFE/wQFPeTMcPi7z2PkFmjJDGx99WgBOSCV/408acHc7sV0
	 Ddjnh0Txfir+zuKyIOj2JF+IMaftEWoRCuMzmWFPZvT8VCeNVUKZej4WY4yYA7fWDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="GYbAa/Zg";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AB6606A31D
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3AB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GYbAa/Zg
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5198302d38so271311766b.0
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093045; x=1797697845; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
        b=GYbAa/ZgcI+MNhRNBnDu7kAykkaSJ2UP5jGX0VA82OYziq2vQWMCZhz2TT0P8uJpTc
         EmMYsY8EbbDw7/rgzi11Ce39e6Xvb/SMQ8JFENJRW856bg++iROa9e70Rr15b7acOjA1
         mwSLPchgnZLYhy5t7HvacY1DYWBsbTsVJhTe/40stvH/DTUfcTxRRftC3uKrRyxzKlzu
         b4ii29VPXaqDFYegvuOwLmmvwfR60w9kIbBfLFrAA7eWDLVhz58jkZynkHg8sIeIifyK
         PYmCHosCSOeFX8YNlLkghxlbSDzDKQrZ+0CKUj3oRACHuWynglI/RHkgI7lUJpL1AVf2
         hx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093045; x=1797697845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIOZLaLCDQfLXAOoI1+4/ZVCoi0B0zW+BHEyeqrodfg=;
        b=IlXDqIx8pYvlBp9+49EMX8q396z8HxvrpiZAtNkjq+CgqQLsZjnx+6stNqvtnqH7bg
         2KTPxSwDbbbDGxwsL1pMmXB+cMr6Danb8yNShWyjHWLkwwrxP9lejgbPNVBHecjChOld
         QwljRRhHM5syJSQMckM5Xme6IIf1TZ4CvUPa7+ULPny3c0XyvIbRdfsKg6ypKE4koCJV
         8TrqnpZUGVy3aL2jMmbFqP/RBhY0dBY1loGAsV3f9YwZptb/bXAA89n6nqbp6O7qiEuZ
         w7xcZW3YZVxueN6NB77HL2ZG15/A5JHdxr5lmLviMJ70LGvVOgzSvtmsRW6L4KkUoQyc
         iZcA==
X-Forwarded-Encrypted: i=1; AL+hErGp2VOfeZaBXks7VfxXO5AaokgI3NQD0rgoWciJqd97r4rAAx0WSCqBg9n919Vn1tBHHOfUpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB8H2XJk2qAtLCG0rhGatlSuGAFQ2THnYAPGSlEOKjHpt2HlvJ
	dVzL08xuSku1BzjPkmZbY4tzH0HHyUv6yrga8fDaYAicJ8tYVAhbe/5Pvo2XUVNUBg==
X-Gm-Gg: AZFdTZeuOXhqBO+1zKlx9thiz0geF2sKazCko24NF1HgmbKpv0u+mb+Lr15DxUY0sRY
	3d289zVZygLSsazXadaw/bGoZB7N1ZT7M/PuUXqvozOoNujIwwTDd690WsWxQXvhfF9JllyByJt
	Acqz6f2fRWYZvlEi1IJbFeVEQnefdAuLVGZqbWNGSmMBx3ZkvNpytkklVjJgu9kdPIiT3+NPrah
	iKpuil7qDRAXCR2UqR5c9xAQKB4yQynbhxqbSzKDJ/13tMOOHvP0ghxijB1aTzy3oovCDjLrbQy
	MRsBzZPhaZ7/unDui50es8C6zAq+xw6QnTdxfOdhjgAfunKydZ4jLBYcz2FmYU0Xu7KVnhcEVA7
	9ogHRyyyn+cPfVi0iIoAJloutbZUH4QezdL90lisnfEhuZgYyVaq9IpnT8NrKnkIb/R/rlPNJyL
	clPKWS1GnSscGB/Bxs1Ub5XRYlSGNHk3tF244LyOuSQv7XfQj98ecFwP368HTXkxajBITEuNoQs
	d7rMmCeZwWiVe0UHwGuIb1FlzEyT/ltU9M8cZgybcVbHm+dJ14dWj6aPyBaLG8FgzQ4wRzJlRjY
	90Cm/P5CaEHbc+CuCATGlkmr4DUjl1IeR6m1fxp86OCGOqcKdIc+ya/dFWxxZl7YHOEj5pERJQH
	sJKDb3/bcKwZgjD7bjqKuaBMcRxoSsiUR5Z7fNNJuxbNgTW+yg1kbIKj3Kndt2ES2+LtVdFYFeb
	dA+AmTMXjayBJh7GyfOUJn87qo2I6wtA2JFrjl9HtARzfNRno1zP3Q6xynHEWU0rqul5cgWZxez
	zx9QE39pjC07kwMITy8Pqa142OmRPIhfsuDpSNWkW1bFF/2QEJRLD9HhKGeRVdYaRYfpRaXo0cL
	C7F5rRYH8n0=
X-Received: by 2002:a17:906:7308:b0:c55:9141:f083 with SMTP id a640c23a62f3a-c55edb2adf2mr128566566b.29.1797093045239;
        Sat, 12 Dec 2026 08:30:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm203696966b.22.2026.12.12.08.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	cratiu@nvidia.com,
	ilant@mellanox.com,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:30:43 +0100
Message-ID: <20261212163043.3651261-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179678566882.3148.4137738007858492267@kernel.org>
References: <20261206230503.627379-1-julius@bairaktaris.de> <179678566882.3148.4137738007858492267@kernel.org>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 03:07:48 +0000, netdev-bot+sashiko@kernel.org wrote:
> Does skb_transport_offset() always point at the TCP header here?

No, a forwarded IPv6 packet with a Destination Options header has it
at that header. That is not specific to BEET: the non-encapsulated
branch of qdisc_pkt_len_segs_init() reads skb_transport_offset() too.
A QEMU guest forwarding TCP with an 8-byte Destination Options header
between two veth pairs, with no xfrm state at all, drops 237 GSO
packets as SKB_DROP_REASON_SKB_BAD_GSO on the router's egress.

> Would an offset that always points at L4 work better here? For example,
> skb_checksum_start_offset() for CHECKSUM_PARTIAL GSO skbs, or the offset
> past the extension headers.

In BEET alone it would leave tunnel mode and plain forwarding with the
same misread. This patch gives BEET the offset that transport and
tunnel mode already save; the extension header case belongs where the
forwarded IPv6 transport header is set or read.

v2, now for ipsec-next, names 7fb4c1967011 in the message:
https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

pw-bot: cr

Julius
