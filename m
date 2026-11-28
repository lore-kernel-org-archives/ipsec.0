Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795874855;
	b=i6dwl/kPlhK4r1cfkCfdtPFf+8fOy/RIQQzu2qhf0pykf2oPRbDF9+I10dO0BaMfGK1j
	 ZKQPtvmAXZiwBTIRmRP9yGSNQvrLsxOFIgnsbBADax3s3NXtHzWsrTti7Cs9vpJduZYre
	 3P7yX/VpQa66WtceZofJwfRDq+arGC9uIfVQZZ34auz3As/jHv6pRLtZCpoxZuRPOISK5
	 EcF1wVRrMqlWuHW9yutEYc/pfUZgKCY/9XupyrryEpjQallG4d6S8cDls8P9+Meb0dIxh
	 kzI98mZUSiUnHllKEimV3NKiN+cBKfZyff2uM7xGke6uOvtS7OmCIO9PUapu9IAq6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795874855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ayl4vL63SRDfFqUS4rNnHQY3+noL1p8yBbowjznB6G4=;
	b=CrQ6kbk1e7PbbuYcEjtphR6RP0FKEkJc/0vGaDLmwQdu6anMMpS76bT2Icex6SZpe0hK
	 7mPG2eHmLp5i+aaFE7PIcGzTo/I5XZTQv31gqVi65tqbqzecn5EAMWf6vA7a5XId3IClF
	 X64cVuAjfCm63cAHk3G1CtbwICY5cbL7tYpDsNtQWfDtsdSii/EnTkoKGoiO2Bt4UATxH
	 yCwobPpS/TGK6GWEWSPSOpDZy/T9XmLEKZ1Hlqc5DMwqhGG7E+wOAbeWdiGVJ0ivHpHMe
	 aeQ+IdsJ3lwYmElCGtPLXvIyMVtw44y8RfJfC66zVSb09UUuwl7z+Zi5U2fsWq8WgMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="jVfNk01/";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58472606A31F
	for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58472606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jVfNk01/
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c40e30c26a4so1779074166b.0
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795874853; x=1796479653; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ayl4vL63SRDfFqUS4rNnHQY3+noL1p8yBbowjznB6G4=;
        b=jVfNk01/bAKBtXfpf2SWcfVEmfE+PZqrjuti6ZKBli57l23yaf8of/JlK5Xp8cqwOz
         Oq9DOs6/jlsGZGn6R52bAyd3De9kIHKsw7XXvUuvqhM7UvpHldVxsv7/m7HyFjZGWOVJ
         Iuzz3RPBafZ01Gpkm8k7dNDiE1u1KE4hZsbN9XpnjDiqjVsq11y6gTrfCf+cOCq8l6/o
         troM40YpB6OEgurb6c1nyIem7ZNYJNVy0nydiGPPwDtsMN7xuj5SomZn/lGOaTwbPK4i
         dnoPfFsiLdp3Lw20XHRAdrjP8yA3YapgTPhub9/ojD0VYPaUys3GFMO77Uxv8mSDgBcJ
         BM/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795874853; x=1796479653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayl4vL63SRDfFqUS4rNnHQY3+noL1p8yBbowjznB6G4=;
        b=tHCjpc9T7k87CVEWZV8HXDnAtLepWsNH7mhPhL7n/z/XNeq3UFs531c2Gsk5FYRPrY
         MS4dI6IqDA2lo8qfZ3g0sjP5W+JOQhUAUVi4LCPFz1Lv6n0NFoTt2GQ5Kz/jznSamPFQ
         I2jTj87KjgONb6EBchExV4vsfZpKv1Th/KpBzP4rrEtkWwQ/EU5YkEam6W8HQ+mJwEE7
         yf/IvMMNHYZZRPyg9MFjSfUYL6iJNPokubCAW2ubNzR1bvR0hXbW/zu2ASuKvX6asryS
         qDZ7uvfD/7o4V4bzhDkHt7CYAYxWwsJ9snBXNwYY+pMBFBXWBANVjMFCFfRFS/DQ/vTS
         DNYw==
X-Forwarded-Encrypted: i=1; AL+hErEHm4ye33on9jxeGjGgsrMu1C32cYcPBHOvjHkX2hQMXPZ0tvZCJqOG4GhqPZtBUKSkf3BrYg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MdsxzTH08jsytH8wNHMaxZWaAjM7+AKVkbQFfbs0cfd6s/dZb
	Xb3B5cqQjpuXdxu+cgaKeDLfUfROK0WbPDmzot2RvXvUMV+E7a7VOKzMbLgNG0NTaQ==
X-Gm-Gg: AZFdTZe8sdYaEk5V3nuWs7gpF+TMMTUMJ2vp6/B3nSTWBlfrX5YJoO9vjFkWeScLaGh
	rKmR9nJk72wRvoSEvkMC1eY3zhAUwV7A2lTfAskWtZY8aURw+YI7OWqeEAa0txQGKf5gGO+MHTN
	rqTesScb/apekugJP6s+kPeaLS39xDh7XYdtQAus8wJ7FV2BDuR0uIciRYA6TZnM1gVcgrSJasv
	ZK8wW70joPzcQ1mXbhilza6Xtyj99niYvxP7gVugcg6OYBqQ+pj9O/Zdgv7IX0+I24hN1j2+tVF
	L7RmSOPAWpE3zoDDqSyqIP85XaGxvpY2j5eFjnq/ct/eErFoZY747p1PS07JX//knFoWfkmzLHi
	3fo8w6HOLPCkh1d/fuONw2aP+wd9jkTrz4hZXPWMwShZcP63pYYvQzmt2ZCOplX8N67bTOJAE8N
	yQhlUcHlQRjeA2nswQgdDwafsspBIWHx/qUYKVrZEf/4ImDlUPcxOIKp98H3b4DO3RmFISkakjZ
	+dttQqh8dqNu8q6AwnvInTiwkv0uZcZT5i/p97XagHfOKO2iKIR33fMAOShReWZilXT0fSsj8PQ
	0qvIadHkJEz6nTEyHsKVts558xhq7ZG5UEYg3omMUXNFj9NvB+LelYqRZkackIzDNGwKBJssLIl
	jVYu8ujD+gLmzr2gcMwRk/mqgM5A8EM0hLMvm02nItFt6HaeQiIoVtoWCvGY/RANZMHGSgtWoPN
	Kfmpz6TdJ17Z0Bi+xKxCMMjVSFXBXl3EfFXb4bLJhiaIeuIg4+Jm+UZkwg9LMHUUynLp8FxGi7u
	CRUeAE63elvTfVx0vtph7JdjoZR/UroxLA3yX4uXsAXH38KqjDUfK5+7Fk+L4CP8OyrH4tE2FJl
	zkIpePyv1AiDL/PRaAKuPHeBVv5HuDjZ98LOqPbdnON06WQ/BgVKJ2iUAe+zv13oc5HNtcIwsg=
	=
X-Received: by 2002:a17:907:6d22:b0:c45:219c:7fec with SMTP id a640c23a62f3a-c51319bc924mr2479907966b.27.1795874852496;
        Sat, 28 Nov 2026 06:07:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p200300f247083200a8c3fd0ab7d20fde.dip0.t-ipconnect.de. [2003:f2:4708:3200:a8c3:fd0a:b7d2:fde])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm990714266b.7.2026.11.28.06.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 06:07:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	richardbgobert@gmail.com,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v4 0/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Sat, 28 Nov 2026 15:07:32 +0100
Message-ID: <cover.1795869698.git.julius@bairaktaris.de>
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

GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
headers correctly") the flag describes the outermost header and
SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
removes a header would have to move the flags. None does, and a TCP
stream that GRO merged and that crosses a tunnel boundary is segmented
with the fixed-ID state of the wrong header.

Patch 1 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. A header added in front of a packet that is
already encapsulated clears the outer flag, and ESP transport and BEET
mode with crypto offload, which keep the IPv4 header, copy the inner flag
to the outer one. GRO of an IPv6 stream in an IPv4 tunnel sets the outer
flag as it does for an IPv4 stream, and xfrm_output() no longer segments
a decapsulated packet for a tunnel mode SA as an encapsulated one. Two
flags cannot describe the middle header of a packet with three IPv4
headers: software segmentation uses SKB_GSO_TCP_FIXEDID for it, as it
used SKB_GSO_TCP_FIXEDID_INNER before. Patch 2 adds a selftest.

Trigger: a host with GRO on its ingress device forwards a TCP stream
into or out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel; any
sender on the network can produce the stream. Impact: IPv4 IDs that
repeat across the segments of a tunnel's outer header, or that change
on a header whose IDs the sender kept fixed; no crash or memory
corruption. CVSS 3.1 3.7 (AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N). Until
the fix: "ethtool -K <dev> gro off" on the ingress device.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its review of v3 the IPv6 and
the xfrm_output() cases, and the selftest in patch 2 reproduces each.

Tested in QEMU (KVM) with the selftest, 22 cases, 400 segments each:
- net (d5b89d55a322), the new cases, 1 run: 6in4 with fixed outer IDs
  fails (40 distinct outer IDs for 400 segments, want 1), and so do
  both ESP tunnel mode cases (390 of 400 segments carry an inner ID the
  sender did not use).
- v3 of this series, the new cases, 1 run: 6in4 with fixed outer IDs
  and ESP tunnel mode after VXLAN decapsulation fail, as above.
- this series on net-next (f89726ffabef), 3 of 3 runs: 22 of 22 pass,
  and with 2 busy loops on the 4 vCPUs, 3 of 3 runs: 22 of 22 pass.
- the v3 receiver on the v3 kernel with 2 busy loops on the 4 vCPUs,
  the 12 encap cases, 5 runs: 60 of 60 cases lose 18 to 62 segments,
  each exactly the frames the socket dropped, as on NIPA; the v4
  receiver: 0 of 60.

Changes in v4:
- Target net-next, as Paolo asked; rebased onto net-next f89726ffabef,
  and the Fixes: tag dropped.
- Patch 1: set SKB_GSO_TCP_FIXEDID_OUTER in tcp6_gro_complete() for an
  IPv4 outer header with fixed IDs in front of an IPv6 TCP stream;
  segmentation numbered those IDs from the first one (Sashiko).
- Patch 1: in xfrm_output(), segment a GSO packet for a tunnel mode SA
  before ESP only if it is still encapsulated; a decapsulated packet kept
  skb->inner_protocol, and its only IPv4 header got the outer flag
  (Sashiko).
- Patch 2: read the captured frames from a PACKET_RX_RING with room for
  every frame of a case and fail a case on a socket drop; on NIPA the
  socket buffer overflowed while the receiver was not scheduled (Paolo).
- Patch 2: add 6in4 cases with fixed and incrementing outer IDs and an
  ESP tunnel mode case after VXLAN decapsulation.
- v3: https://lore.kernel.org/netdev/cover.1795284858.git.julius@bairaktaris.de/
- v2: https://lore.kernel.org/netdev/cover.1794139176.git.julius@bairaktaris.de/
- v1: https://lore.kernel.org/netdev/cover.1792857378.git.julius@bairaktaris.de/

[1] https://lore.kernel.org/netdev/179182559332.434549.18294510093742639467@kernel.org/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  12 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  16 +-
 net/core/filter.c                             |   1 +
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  18 +-
 tools/include/uapi/linux/bpf.h                |  16 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 538 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 472 +++++++++++++++
 19 files changed, 1091 insertions(+), 41 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

