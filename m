Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613596;
	b=5sDnENY89cz5ac0SJ5Qii+3vX5o/BF61gql5/G0ew/yV8GRyZ9ftDqLK5+ETPYBZ0aAa
	 YzrCoysu2meRvaj1AkKBH1MstKz57uhT0Ebo3l3WjwBTI0E9bUxOthypBtPweFe9rxeIW
	 5szO+GdEh+/i6+wYnYvnGCEBvkmOUJy8xVV1zRukHiVjPm4A0Lu4HfEDCQ5HO+o2aVYTS
	 IxRE0dLLrtdvjmYgqBw6IhQia9QXPOroJDePqHKKcbrjNPlmMeiyo35p3MqMg/EAntmnm
	 KsYan3w50ys8SgV3UYAC00Mej/W533+gv5h2eWReREiEGZpq1GRFGd3WWeny4sj5Elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
	b=cpnYHCMKSqtjcoYRYr6J7nkQB2INj8s609jQKv2SLU5AHq+hHdLJSIJJZxMo6CPPTIOK
	 3fnMU5/NnhhHW3rpmBBYtc89eIcCcwxLvuj+7VKiqxu7Z3AjxHiE0aIHUtSmMaCoiFRIu
	 pf5ki8me7TvgBYllkdMXLXHysnUAzMDV5BzuVBHcWtIR24UaVI0fBqwfOW0bxQunrAorz
	 LWjBh9z8XaEzgNkG48lpd9WSZa0B4BiO8ZLLfJlYJ7aOsBSke/K0g1J3Ke9xR9HLxLHn5
	 obpm9tFp+mH8RpePEwQEZVFxgGnNz9E9PQvq9Iz00D298UuLbFvZkmwnQTxkL3zAXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Sogq3LSF;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7F0606A31F
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 03:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE7F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Sogq3LSF
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1906423a91.3
        for <ipsec@lists.linux.dev>; Sun, 06 Dec 2026 19:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796613595; x=1797218395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=Sogq3LSFzudiac2YcL5jNHTEoZWXHgLos3BycdskBjel69QQhhnCgOmjAaeVhso4Gs
         Qwizr+7ZP6aCvKMqdjZpAcPDglNxmB0as9LdIrkhtJ7qG67fphzGI5VWBvJs0Xw/5UXI
         lKSsi6p1sWe/yx3aizKW13zxHbjY1fu0co4A/CddNX6Rlp3fZoB0WLGej9H+RoA4kzSk
         pMpb9oAug1gTArRv0XZK88l5XucOcWGHD+cfRQ9T2O2CB1+dZckVvjIHGDUsUPTqhO/s
         Emm6Mlf0LK5IzKwbX11WatffcunVgQAH5nRsI8pNUWJ7cmqrOI4XYUfqcAj9hHl9WVBf
         nm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613595; x=1797218395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=z8fCwyjXhQYa9+t0lgcP69PVnUuxuGGEJpn0iNCNlSEJshjYPBc3GFUzMe1D3GsiTa
         hAIDV8wotIhvlrNieLOrtQdwp64AOrsuEfMgqcaYt9Qz6J+l4SzYldeP3OLXO/JDISNg
         YZmgEsltwBF9nHL+Q11GNtt3O9TauDIU/5MWzs47lv6dOZa1OMgqdSReEVVVl2UERMXN
         DdS3PQtH3wzrz+y27XpsPBT9UAxDwxDWZnT/RwoOn3EGhNUWjQ908qPW8SrzTkPR/c81
         FtzUn0Xv0tCCaH2ZmtszlZ5fDlCzycSapZrR8LzfyMe9VS0zOcCvYw1yxlvuu/3bVz89
         4t3g==
X-Forwarded-Encrypted: i=1; AL+hErFLua0mJKhPNLUyn7JmQtsU/N2pBhW97MwQ0ZKT8idSIlyPejAd/Md03sYZAr6CwFCRBSrSPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWez8jmfOUl5PPTJMEPeBcCPFsllwEofQaaBa0I2o/WgAPtDlU
	fYxBp3vC6XvA0QnndNOrkVUpBj6rPtSoB3WzdhQnu0NxUMfXPcjLcNrGNO9ApEHjdUQvRhNIkpR
	REZUdJkO2W7J+keaI+7dpatdBKhB6TF+AlzWORlS6bHGUn/E/WPFB
X-Gm-Gg: AZFdTZdIviNoBHEZspVCAnRgcNCkjTbxRtOVWKQxLCOseBy1wT2I1PX7tokWi23iJ0h
	TB7/7fbop1lxGkXTkPFQ3x6MPl3KxaUE2NW6v4E0ULm5TI/FY5DwfUhWsrjInhwU29eSn3gjjXN
	OUE828GBIH7WN/jO+Yw93iZGPFsNRO/Oylr7kOiEjP6zr37Wjk2/Igsfm4qsUjgvtsvNhOQjbgG
	6jiiv+dZ7j4RCtu//XCy1XBUyv4ogS7IfMkrSAQuA66nFWrNcyQ28rxtCjNtkhmOOKKGLOfqHUl
	VHPMhkpLF1wX8oV2B+5y+lInzpDAk3iz7MEWYYZK0GVkXUlYIeLncy/FPSjAqEI6KUDSox4fO+e
	CM3J2njdOFmChBYEjlgZwyN9zvSc=
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr8285290a91.26.1796613595086;
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm2057858a91.1.2026.12.06.19.19.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 3/3] xfrm: iptfs: keep outer packets within pkt_size
Date: Sun,  6 Dec 2026 20:19:54 -0700
Message-ID: <0351b770-db21-4ad0-b06b-48dd6bb21fff@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434315.3146.14435933528551398228@kernel.org>
References: <d72476bc-56b1-4d0a-8e1b-e21107a51564@mid.andrii.net> <179601434315.3146.14435933528551398228@kernel.org>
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

Sashiko (netdev AI review) wrote:
> This check only runs when the SA is created, against the header_len the
> SA has at that point. Is it also needed on the migration path, given that
> the new comment in iptfs_get_cur_pmtu() says migration can change
> header_len?
[...]
> Take AES-GCM as an example. On IPv4 the overhead is 52 bytes with 4-byte
> alignment, so iptfs_user_init() accepts a pkt_size of 60 to 79. After
> migration to IPv6 the overhead becomes 72. __iptfs_get_inner_mtu(x,
> pkt_size) then returns 0, and iptfs_get_cur_pmtu() returns
> min(pmtu, 0) = 0. UDP encap adds 8 bytes and opens a similar window.
[...]
> Could the pkt_size check be repeated in the clone path of
> iptfs_init_state() after __iptfs_init_state() recomputes header_len, so
> that such a migration fails instead of creating an SA that drops all
> traffic?

Yes, it is needed there, and the example is right (from the code; I
have not run it yet). A migration clones the SA with its pkt_size and
sets header_len again for the new family and encapsulation, and
nothing checks the one against the other. When pkt_size then leaves no
room for data, iptfs_get_cur_pmtu() returns 0 and the migrated SA
sends no data: without dont-frag, iptfs_output_queued() drops every
packet, and with dont-frag iptfs_is_too_big() turns each one away and
reports an MTU of 0. Before this patch such an SA, without dont-frag,
kept sending, in outer packets larger than pkt_size.

It takes a pkt_size less than 20 bytes above the smallest one the SA
accepts, for a move from IPv4 to IPv6, so it is a corner case, but the
series should not add it. In v2 the clone path of iptfs_init_state()
repeats the check after __iptfs_init_state(), and such a migration
fails, as creating the SA with that pkt_size on the new family does.

Andrii Tereshchenko

pw-bot: changes-requested
