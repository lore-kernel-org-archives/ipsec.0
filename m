Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589373;
	b=ArrPv7T899lbkfk6/rkP9Xeu8LLgIApDhmniB+ERrdbKxagbSKNa1ag4zPlOVIrxmIb4
	 +I58mhXHLj31Oxk4kYo4pfNUNAiLXwvh8gF3dDa27TU7h4WYt+opbtgzLD+htY28EEZxl
	 tvtSV2uatYni4Ylz62a/M6O5QB20GNwi0Nz2aoiIZflgSYQysw+QJx26NhB8SSbYb0Gvb
	 sfU+9tVVPsaz/e3YHV1tqvscwKvviKKWuWZdSksZk7uIiTwF0PylH0AXNnqad8sQozxhK
	 Tn0e+bFh1CRjuzh92Y5haipt5u4EOK2EmJCr+ObQ0Amb0WjZOy83lqnUxyLqTu70LfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
	b=tAL0qteP4qZOvIWLsEB2Lb4tYbvvAyhd+zub+z9LCTfXS0flGeAUgteU5T2GnvAgpE+N
	 0sB8q2BLXFBqmkgel5N9PC5ZObZEDVVE3Ur4Jae9HpC1t9WDKpdI9TAAKnk1mo9Muy6jx
	 VIa9H9mvRfbkqMVIkfdb/vHqzelLLMGIJ9/rAyQESHek8Icobu83mpjHhrei2JKM8wjqg
	 3M731IB59QjCtc0uJQZW7M70tTPxEKLUmqNsx/vuseCudpy7eKh4mIVfbIPxKkGzhRLCL
	 Y4eysGqFUyhZ45on0+5xgKqr1Vf0mhoYRD+q9gAIExzLfaDAXIG77DBfS+FyQGe1gWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=e3vNe3st;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE27606A6B5
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 10:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE27606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=e3vNe3st
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2439336a12.3
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 02:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589372; x=1798194172; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=e3vNe3stnhFohI1k70WcYMfHINMAckaMtQu8wHEAIaRyklnG8zHc6FrU4nCefsDlA1
         azBfu+dPoaDwzz4q2oYF3xfsohmZw8UkVKUjmy4ZruGpMjWJGLgkLI+cs+7njmJAidkY
         cWDDRFzVWZFMzkI3NRJDWo+SKWEhzobjTzUpWz8DoMe69dNygGVeLFI5fCxd22vnWUin
         3ppou2NbS7FqrbbZ5aLzBPqBHOGsd3kyTEH3SHLwRpwdr1TCsnDdtM4CSa11CjzlJp8Q
         rdnbNFophut6khne0j2trVFXc/xCoYh2ILwCE3/7VToNMslTpEAya8bXjpwEKPvjH0Dn
         VDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589372; x=1798194172;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7P4pPFAXLga6tOJPiYzYKLRKJniaP8CFcVBQk6qWwE=;
        b=qb+8rK4Wuiy6d0GhJ3D8l4jYgwEkMZIhv+uWxBjRk82R1mtP/hgwY485dHXUJN7JNm
         AYmeM7ukCnUN3x+3E3iDHjWJKFGIUMt/AEFbPh9FSO9oePv7IMDwx57G/XUKea7mUCj8
         Knmq3kzPdeg13+p39gSdDEW8f4f4m5Ud9qi1TSl31/0q2CBIcJgMWddfXhnTCI7t3NKk
         grC7X1VW0riqUUvdxKvbu7IB1aCxqrOGKXlBen6zEzDJ9vwH6Fis1Gx7g6gFPdbDEK9C
         iZ80GDNzfYzEgGiUwYU2Tt6LcLRC8315ykxTBtkmZDn9SPo7m5tgEtNVMyMC/ySL86VZ
         qO4w==
X-Forwarded-Encrypted: i=1; AL+hErGrJxYgy49DrWbB540QhU+FvrjeeHg1wLV6uik4lQSqCO1LIn7vvnxO+up8Wodh/3BD/Q5IBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGKM8OZ/cO3v8wYfAgIYQ5XYMP+plAiejXG2yS2BsPTDMcY6yfS
	LXBUc5gxoijMQHIRSpBCDoWyqerQutED6/bxIkHF1KVmUmMPMcGaOoHExUUlIujanQ==
X-Gm-Gg: AZFdTZd9WiYgTptFK+QLLPlfWVDLs2xgkc4swGElC3Jc9pS3rAvM8hSJl09470teUCg
	bDnYQ/D2DQXpwtus1Qr8OaMD3040I3tKDc0GpTN8gheaztt5nahMs78Xc0FZyXqRFoKwdBrJFo+
	QaYunF1pTfZ27fsWHJfLouSvN35b8HSA/rQqmzKGbbGJWmKwVVf3X3OZgLUaqIx3bMzMy2b7FV3
	gEVoljwU4L0Mcs5HpAUcCFYlS/Ub3ZHlhaK6yp1nplPi2/dBq7iYke9u7U3CkmkfB4NHhnz4Z+u
	OYcQ5Aqjhe01xLVD/D+twPctrpgMMz6xldfKBRHL2KE1tO4CpWZAbODV2QBOCh5q5zYdCg4UJOk
	Wy37qwORPXABZyMMc4bJHooUTbHpUi73L5EsUu+pMqLHxOpweC7ZHcnHY6dPqCVXOGz2IYaA3KF
	Fy4LkkZ/TyMbsu/HbNDDEUWcuSf/TGQFFl26tCEo4YvRn+L4u/9C70bJKhL+JPos6KgZozCSZy9
	WH0m7SV9wUhr2RDad68t4BmVibtSA+cCBSI2R33jWk7+jADySyPsFSVvjiqkzXCaG1E3r0BBhEO
	4kjYyp9l16l+N6MaZbvWyPbvY9VV4MSW+n5lCp2si1dLwsozFSXwx5VqZQ9NLhDZIVbCIYN1ufZ
	bMuOEuSRrAGevbmu9cYQ2eXQxBIxBSBvAhUOwyfhGAfCE175d4vkNfWLHli/eJ+SE4TFMeyoYH5
	EkCpkHkAjNtalKvLCjxf+470V554/rKjZ9XmBhbHcgBerdne3EvlwH8+yWzDHX8Zp+4jLWM6HU8
	8ZroDbYB3hbfcJ05/18GM+1pLDsE0IITIOdVxmNOl311uOtXr6coHA7Jts9wdAc4XsbLjRcW41+
	TH7w8g6c2L5e+1O/aQKyYIkg79oE2ZnH+UU=
X-Received: by 2002:a05:6402:4442:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6cb36342934mr2718855a12.28.1797589371673;
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:51 -0800 (PST)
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
Subject: [PATCH ipsec-next v3 0/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:50 +0100
Message-ID: <cover.1797588978.git.julius@bairaktaris.de>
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
two new cases fail without patch 1 in 3 of 3 runs (237 to 599 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass with it. On a kernel without the ESP offload
types the v2 cases passed without patch 1 (3 of 3 runs); they now skip.

The inner transport header comes from skb_transport_offset(), as in
transport and tunnel mode. For forwarded IPv6 with a Destination Options
or Routing header that offset is the extension header, which plain IPv6
forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Patch 2: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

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
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 3 files changed, 94 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

