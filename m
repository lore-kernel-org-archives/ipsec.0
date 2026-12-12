Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093001;
	b=SBhYrEiqGtCgwiywf5HNSXA6o2e+nxElr4jDg6PQiAKey/Ix4KBp9mM3dZ31SqapRemP
	 ewMBXyeL4G+Ks6xkSC5Sh+zXtpXLHg0YDEQir8Uf3cu/yBmtOCSOVJTQaoaFxeeNi6Xot
	 JO0/Nv4bfUjSwaAH2vXPcEKyMloGmG0Uqko4rTIy2iOw7DspmXsIAEV5VxMLaYbGr4583
	 /hb3iKDork0vf3dgcZ0ww0PNn/DsB6d3L8eAyC6xhX2ZjaqojEMrbezjsdpi75Rj5zrxA
	 H8qg7P+YWlx0Mzo86nzHj2BJYb0rqPPgln2/klJimvdrWjqFMPgdlfwQvPc0FP/JIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
	b=VJughqCPUzERcvfVT0OZ5Vf3v9uoWzNP0kmq55bLosH1nXuKKUwbYER7AuKsra8F3y07
	 dqU7b/72jBZIpPZ0eo92G7aVg0L8PK99NlDOr4Qymr3DK+G73hrpdv+W+B62nDk1LmhYm
	 A+O/NCJoWAU4I0ygIr/uvkJqigYBMYFdQG9nrYEJhGLwjFE73whreyOg+3x4X17S4Aosf
	 VLOuQyzK0LGHmWlbN8Srp4LH/xbXvyDL2gQFenxeNnvgWWkLOrRZOPovtmt+5W50zgFkG
	 ii1Niw+SMlTRTP1M5W9rhhc+s1sBpYj94NsLDLqbPKgtJEQuny8a9VMA7bwb9792Qsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EdF+ZloQ;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D0B606A31A
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EdF+ZloQ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55410acdb0so277676966b.1
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092999; x=1797697799; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=EdF+ZloQEgpjvXZ3MLprUFiTU7vneS2uslKKVsVBhdOqqUaLN2ID+hnNBtIPJQbCa3
         fygw9xBhd2KpPJFxz4rjXNBtFQe+/zix5OosJwd4eW9RsKnvi5uW3lP6lHo4Yzsp8BU3
         KFljmmFONrlFx48dSY41i1lTijRSD6EVFF5wB/7KuxdTb28vW5uBGCQ3xyERpfiWwRSA
         iCrCQe2RXMeP+0yRbUK4YCZIYmcrkT3xOQtNve8xWa+7Efz5HSeiiAKTFrPO5xxX+HIT
         aLgqc0YIThQs+RX3s19HOPd7Bu6Q+++9Oq3543QjZOaEMDQDPZN2eIpkmPkmvqObeP3N
         f8ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092999; x=1797697799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=btej9rIcr5xOwZQVDNBIucq/BoAbKFbhy32Iw/w+RRQykHxY594SkQLAh5ZH3iHAMb
         hhAND4Qb2Q+qMNAexcyugtDDcwQ/F4b64TCKwOU+Dkm3r1yKj0e6yNRL1NHx5lV0vnF/
         UdpJNYPxvuDfU+xwTDQvo2dr1TEXFh73UhoTs5IKp8ckLqe3csYCe3JsoGrodKy3zmK1
         pvVPpLlxU/RH0OvotXT0Drph0LLfv8FTk/zF93s2C6Yef9ZwiaBvI0S3MSssN5QA65ej
         XM1bnLiKEM2PFzbgEkgwDbXpxEECurlee4dtDKWttpyXZRkfzSZJEtZpvJ0cMTRQo4er
         OqdQ==
X-Forwarded-Encrypted: i=1; AL+hErGV8TUdawdCosV13+89UuqGmyIe2qTJhw/BEL8trLmFQSy0PMihLiExKPGBdS7QQCngIY+HsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOyAL/uTs2W+bhwWMFVC407o/ht0uN0P0f2NybG0EGYcpKaldV
	Qfqzo/e0WQbGo+xYF1/Y7PyPAzyG1YiqEzyjCgDyMN70uasHBEROUKyfQB7f0cVyQw==
X-Gm-Gg: AZFdTZc/hsx0RSoi5Wghae1qtIJylInWwTZwSRomtqPUUDwVoHCuAxwYdni1fAyUZ23
	GRlunfBQyuDEoCY7yDs5h9M8bCAhOS76r6M6WDjFljtJ8iydpdViOpQlJN2y6Va5z03a3JSnmfI
	BTfZWtIAxPJC8LWavGJGYV/DNjkMA0FjrKGqmtfX1DOofTlMAMG+g3gKGh4Wke3nLibVpFgF0tw
	qGTeFEaDhxhBIrbD2gWJAgEkiHKNMnU9LPKCnbOIwrO8JU8tCaV1VQ886vIf5cGyjG8tdFy7VsS
	Q6rSRNYpZgyEgvMyeOm3EGpAS3+WSA3kT0lPVBed/g3tNZPjKx4HYjCJd2esBmhC1g2ifcTBG9k
	JJYMxhEknMMLqZo4Vh1wKXwO5smgKCAivwU/BKYmUHxcLuWgLQ1hLTg2d6N4twZpV4czLkYz1Tj
	W5SO3HZVWSQy2l311NtKLpH2TLsbhXkYJQBm9+iq7sl/Smjq+RTM+NBgZMKIERlt2EGxmtSzNPl
	7K8Rp/tIyCGx9nnh8INIWfYRKX1vGueYPUZp/Z5dPIGlBmS/x+CbztbRar1J6QdKFa0JLebDdnt
	oVyz8k9vmr6BeD9KWK8gll9LF8HFIJvFiyFDNFc3rWBMITM/1qbGQnV7k/6EGhe3S0t1vqbqbxz
	KrEnwrpf6tCKVnzPs8fw2+CmfXDNhCMJTmQOhW4IVaesJAhOJ5yUpcDJYNJbRX8QIkLSRvs3edy
	xcpdoEmhtXRJVgnFPiX7X/dYw25Uy4KKBfpm9sgj3/bVVBH/IziTYecGjH4sJv4PSqENAQ/DHUB
	zWrJtugRHINtAY5KpKsMtgLhInThAD/924hnZnY7Wx0aQF1r0dJTWn2RCoS33Fp1PMrK00GJrkM
	V+/6iagK7P4=
X-Received: by 2002:a17:907:1c89:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55f3c22cc9mr82814766b.48.1797092999391;
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v2 0/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:51 +0100
Message-ID: <cover.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A BEET SA drops every forwarded TCP GSO packet that takes the ESP GSO
path, with an offload device and also in software once esp4_offload or
esp6_offload is registered: the BEET encap functions leave
inner_transport_header unset and qdisc_pkt_len_segs_init() drops the
packet as SKB_DROP_REASON_SKB_BAD_GSO. Patch 1 saves the inner
transport header in BEET mode as transport mode does. Patch 2 adds
IPv4 and IPv6 cases for it to xfrm_state.sh, without an offload device.

Found while chasing GSO drops on forwarded tunnel traffic. In QEMU on
ipsec-next 4d12fa4df5c1, with tools/testing/selftests/net/config, the
two new cases fail without patch 1 in 3 of 3 runs (180 to 413 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass on both kernels.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  xfrm: set the inner transport header in BEET mode
  selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA

 net/xfrm/xfrm_output.c                    |  8 +++
 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 3 files changed, 79 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

