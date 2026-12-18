Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573673;
	b=pZhvn45ogCXFMffie5+m41xF3aLwEmD685ScUNtRLSDrUphzDvfL4X1dtBG8w7o2a49d
	 eoSSerWz4oZITC4Zdhdw2kRFzF3/APY+mlbQ8GVNtw7wPvzXCto5PKC9NgY+IhRhzuB/w
	 u+QhXD19a9/xBuZSVW7gzRn6eZy8d/H8eayAoyGwlLIRUbInOfSWSJO/0dR5InvXhYnX2
	 1u10VPPE2VLoFLoIGHBYWMArS6DYJ8x27kxRPeFikJ8XwZ1dN9T2+OeHTlUEXG/whp0Rc
	 94IXn0Ublkz21SKqEUhHZ5qB//Pd1fE3MOIC1wXC3NnpSAxM+9ch2V/TqLb8N4zdpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
	b=q0YzJ/PXNLbYQNtrRNcoE0rJLdewxaa6qMajF6mBS6phqK0AzVBswPJHsAgWZuaa24sm
	 i0WXuvhqujhR9km6slj29gR+n/h6rvCkNweQ7f2f55Uv2DvPQxa42N41MNBvxHNtBgin0
	 wuxmCqCrnuPazLOi9P+o7Czh0cdtEmtEMRXlZlmrDZ4G8qvIoIki3vhpIeKzmfxPP420I
	 P5o0+orU2KvTGhQ82pqBVjkc3ynk9T6/OWdv/WIFuTPU0gamWWC6JoFBLCvy9UnO43fSb
	 iE38i5EKmpeAKSRhYGk3tasySvk/HbPTAsxow5fN/vr+jJumyWQf0iCcm3V6RXe6eEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=FhIWCqF1;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085BC606A31D
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 06:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=FhIWCqF1
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b7d5547177so15524857b3.0
        for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 22:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573672; x=1798178472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=FhIWCqF1xPvtpi5XjkXZ/SRNWg9zW7kFT2lEDCtQavWoauDTbWhYByOVb0yroFrrfz
         wFHjgUEarQaifz/O0o05Ic+IxB6sk0JWIhPZJS/sz0wRKCA/e7T01L5pWCVWPIkHcx0p
         N5CHyu5RBe5XTLysF4U6NSvkfSXPijdSPDKsoy9LmQTc2SgNjhMGqqYf2/zgw5b+4WHy
         C4MIHAKMtCu0hMXrGry9XgSzUJjGqUaLHuxIjVaaDZ2NvpxQ3fCnU9q6QX0yL3JDkBkO
         hNfcuTrhKhs5eHYoPPWf+nWPdI5IjhWUyURlBFBKiKrTcs432mMqt4EtQqMJnrnUXdeR
         7D+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573672; x=1798178472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=xWwJuCmbw5e+J+njesNuPtrBCSORu5SOtEQSBC/eOKzX8w8WlIpRSN/7Tzg5AtWxZr
         a4vY6SpZ3OfqLfrgzyIp6bAQVC0dPbhXz6sy1r+1iSpof0sF9Gkeglw7TE4JXFlH9JCc
         C2CIi/IDJOfOOraWqB+tC4bF+GZo9C55bp5xc9Y6wIm6k5YAACWw61S0kj8D0wSGBtl6
         tz6X/uJrZrMAvoKAvEw4ASOIan7cSq09sBpOTldXpaYRK87CrmpozcfrEqDRA6EtNcje
         i3mA4qsG1RNuEc2bO3NruZUzhW1j02MEQygUKRJksir3SjOB7Dk4i9SidOnSL1r/4t7j
         IvTg==
X-Forwarded-Encrypted: i=1; AL+hErFQy35TonnUGf7C27oAprb8R9DPTpZUzISRKRW+USdJPKQ1jRf0vt3iJIRgjKAi3SIwttSnBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGbsCIMZCQz5YVo7xRTVPX0LCdLQBzdTHONXpQ8wz1euq9eLs0b
	/j6aMm0hMOr9haUzpLTGpvDmI86t7hV8bO2m/5xJGwSxiInWyxz2OOgyarG7TuFzu186OPkdPAR
	qAVPQ01lOuYC1kzyKZa7fV9MAQK0JNYosmCQK9EvbyfWhY4QQOGAy
X-Gm-Gg: AZFdTZcNUHy5HEL/Ne2hfv/W6cJX50FC/ocJMamTWsZ0R4B4yz9DFuO34EPtpa7HI09
	3aL+GfICVsznPtxdQm8facudD54ontFOzrQG2Pe6VUxii1bKcgL+cryMTvNL7x/B7gxT52DW8W6
	ygCWxXdQtPJpMvcaUSPEe2jQSo9fvL7FSNZx3DzZjS4pn2vzw4/vKVN7d5BD4n4bQgJmcev4vev
	2CJaXq6DI78M3e6eTcUFkkGfs85MYc1NloMi2OIKSoWQrQurzoV+Yj57M6DQYMsHrKn6c5m/fin
	CdqoI2BWxdKFpO4ctaTRJsYZwLFBNKZRylfrvcV2cYaP+xXQ0I/tG1BsECd+Rb1wDbz+ZyhB4Wr
	7qEgxYReaZzYFCam2EC/bsvztMgCd08fZE9jtOg==
X-Received: by 2002:a05:690c:e185:20b0:8b4:cd96:e2c7 with SMTP id 00721157ae682-8b7d88d663dmr11510897b3.2.1797573671908;
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8483b4bsm2629557b3.49.2026.12.17.22.01.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:01:10 -0800
Message-ID: <fb0cb758-69da-4e68-a564-ca6226867dc3@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayOaXW4_OfsdesUh@gauss4>
References: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net> <ayOaXW4_OfsdesUh@gauss4>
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

Steffen Klassert wrote:
> This one does not apply to the ipsec tree, see:
>
> https://patchwork.kernel.org/project/ipsec/patch/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Sorry about that. It was made on the tree before "xfrm: iptfs: report
the too big error to the frame's own socket" went in. That commit
drops the sk argument of iptfs_is_too_big(), which my hunks still had.

v2 is rebased onto ipsec master, with no other change:
https://lore.kernel.org/netdev/730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net/

Andrii Tereshchenko
