Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424321;
	b=JDI1SQte3cWF83f2Oy3cW54DVzT7LRK4xvUUKNK1fNappv5Sbr8xiHD1Mk1sII2VBXci
	 K+is7WuxZ7xnE9FEATWE+bEOk/H5BDGxap3DaoSA3hZ5RrOw2fwjJ3zt1i+Dd8tcuQQPP
	 K7BWlpRe7H8sMoQG/K5OnPlj92Uqp6i3Y90Ksi7bVODHYP5t1tVgGoYQb6HBkZGUa+C5w
	 wXjm75oh207Pv2xHUCMOBvgXhQiuQK1Fm7KsCKSZ3X3obeH3xJChVB2bBeVsDOY2N6Zca
	 eDmWp9+ZAp5mI32t2m3duiVISqxbzSVVq2XiEO86JID83e+uz8t8UVmoWV5sCBMtKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V4rYtJVAyq7QiVNpqWI541lIBkw3BL2PbP7SNMD9LvM=;
	b=sXMEjxURlJOyXZFDjVyiKhNScZ01cscPfjNm2Pr3d44XCsw9KdNxOxE0MdqZF+HHzL6p
	 hBnHRNsgMIJWK3RDZifJsmkb8mJwE4JMWw+3ZII6CZu8PFLftTOdbS3Fl1hgO7rcEfG2Z
	 a86GMB5cUh+Md714d+EqpCi2H3mKGfq0AgMKcc/WKl+tIky9+e10GaQ1nBlN8XN929t3F
	 K8CFzr9XJv/1pnAmtFDNB/pYzFBp6vzsWbot1n97gGSKaAr5VTrA+pvJ+zH9gKTLq/uRt
	 gcQyZzsX4U6jKBJeIR7yy2J+u2TGM6iu6sqVMgInPCDejtOJGRUhvdAScJrc3CjdY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KQPe6SQq;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF7A606A339
	for <ipsec@lists.linux.dev>; Fri,  4 Dec 2026 22:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF7A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KQPe6SQq
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2093361a12.2
        for <ipsec@lists.linux.dev>; Fri, 04 Dec 2026 14:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424319; x=1797029119; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4rYtJVAyq7QiVNpqWI541lIBkw3BL2PbP7SNMD9LvM=;
        b=KQPe6SQqj1V3CQMFiJYGO8cPlLLCPinbDGof5VVzuYcF6xxwohL+oOorY3x84J0wv3
         ulLCgNK3XSnhhLxiusoPULv4AbFQn+Icmugr1hDW5gQd/RABxBVJrLmNZxLZsNLrucky
         lzvhuwLW5tvGJQGOZTH/EG5Kk0wC0vJa/tbgR+YQs6Hvo81dhzBz2DgUosQaZNw3Buj/
         8OJX48NTIqqxYhKM3MZv2lOAhrVrtm6Z5pQGO8Jm2HTVo+0vU4cQs17Ipl6SJehomx+p
         /PpsnKhJ2Gxlh+smTOMn1VmKHeTiSOI40MYbzvx7c/D9QU0yowyYd3EbZ26UZedRs/J8
         mw7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424319; x=1797029119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4rYtJVAyq7QiVNpqWI541lIBkw3BL2PbP7SNMD9LvM=;
        b=TkzkfUYWgzGwnVlPQo/GqeoIRHKC8naIFR9jeUv+x+QJ1DUUDPn/0vqeVSkBGubQin
         EhyFIVziJMGdcJMySdhkAbbpiCohfDAZl7ABN/wgnH+tPCbXOKbn2i/6DEobWNP9Cujc
         JJmcF7ZiN/R+hFOKTfUj8qRA1at9+LvA9S6mVLF5DSDtVe/YVu85RMexfM3c3L9X0m3Z
         I1OBDEdH8RpBI1enfNb1erXFFe5iVj0tXpUIZ9SVSQhiEY1py4DWvJP2qZc/NA2ohOyO
         ecHRdJJ6G0cS21WYDVDWro9lDzfLdLSjNppoRctuYenI3klm67n/fbVcLHgtvSogl877
         bzhQ==
X-Forwarded-Encrypted: i=1; AL+hErFOAANUAR32WfZvFNFh3nDOqQIx7nsCRwkVdy+lGjSaXdWPu2fEsMTzrQW4z2HKLpnrNfxyBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEBLMKeLs6VQeUAI3/X1WEC9/rC94XP122W0NpNV9WeIeERZ+lv
	6Y94oLCteYVJJWLHAM57DSfmC5zD/IOl0cNMB4u0Y9ZLMStmtWQt0zdln8WpmrWbnQ==
X-Gm-Gg: AZFdTZc7J6oAkVVNvlj09dll+MK52kb8Pevxpk98M6bV/VIfrc0uw4Ej+rIpv/Bu+kP
	2aGdknL9Z0T5C2fp16qu9vBL/TlhCALBpcfwUQnW2fBWuXH9vMYWN6Es5S2GFUVpa8/f1cC6+Qu
	gCreCzfTOC6WAtA678WpvabhA0K8Jqn8zEV8UmB8nKa3F6hP+2rK+jm+GEjcha+A3fHpNiZPaMn
	Ub4oRWRpH6L9/4gF9c/+mtMtOYgoFrbC/mV3Lo8t04c2xRuSOT9AO5PuFroETxwsI6Y7qBa8TL5
	8anCridoSU5OdbbuOgK1xC/stOAzNDbuVaiffAehmJ2N44wu2bq88FYX4mnnJJ96dfwi5tgwzih
	9mSKyKyOPEMKwFL6JC2Sug36CKnJ8MWLRJ/YZxN1G0dZPNi+L2ri44Ff4lb83maHIWJbGT+gSZD
	QZEHYHDS9aWTVuIj8C6Upi4gS/tAOBG+z3blf25O1yaraFRPOpjjMYJjrbt5DigAaANDu48g1n6
	jxPNLd15otXu2UiAa0PfxtULPsZhpkBxHk9h/8R7uKeqZrmVqI/33eHqLAvWeobsyd5y2Czkj5O
	Ss4qJNXKdZ6ZajRqfkGMKqP7OeyV+MNXEskWRPmdDicC10d9f6Nlj3jqtSLCOyPeO7pJq38vdel
	cSdC4Jbi6I4cjfJCGD8gFwwKFL3+ycihkLSIo8d+L0DoiUbeX3aSVIMoeMXNT8OgcmGRb5Bco5Z
	tpdVUKb7s9MGUFglE7JTEWKm87TP1UZ/Nb5jUTem48yrDnzCj6uVphzmJpSYXDhuyzvsCV9cKU5
	WsZC96Q+D/3aH5BTsGllPRuLkhxoTWNGg6D6CHpe2kSkf6sBFgCEU4YN5fYDhAvbcrdfm+a+0bW
	/Lt55m3n30VjiimlmXYb5FGNnsgym0N7LDqjNy6uDMKnqMVMNIEcIiS5hM7HuQo=
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id 4fb4d7f45d1cf-6bcc1641c61mr2652838a12.11.1796424319089;
        Fri, 04 Dec 2026 14:45:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm1366837a12.6.2026.12.04.14.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:45:17 -0800 (PST)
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
Subject: [PATCH net-next v5 0/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:45:16 +0100
Message-ID: <cover.1796423662.git.julius@bairaktaris.de>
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
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_net_shrink() when they remove one,
and ESP transport and BEET mode with crypto offload, which keep the IPv4
header, copy the inner flag to the outer one. GRO of an IPv6 stream in
an IPv4 tunnel sets the outer flag as it does for an IPv4 stream, and
xfrm_output() no longer treats a decapsulated packet as an encapsulated
one. Two flags cannot describe the middle header of a packet with three
IPv4 headers: software segmentation uses SKB_GSO_TCP_FIXEDID for it, as
it used SKB_GSO_TCP_FIXEDID_INNER before. Patch 2 adds a selftest.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 2 reproduces each.

Tested in QEMU (KVM) with the selftest, 25 cases, 400 segments each:
- net-next (d5cf954cebe4), the 6in4 and ESP cases, 1 run: 6in4 with
  fixed outer IDs fails (390 outer IDs the sender did not write), the
  ESP tunnel mode cases fail (390 of 400 inner IDs renumbered, or after
  fraglist GRO no outer ID increments), ESP transport mode after VXLAN
  decapsulation fails (390), and after fraglist GRO all 400 segments
  are dropped as SKB_BAD_GSO.
- v4, the same cases, 2 runs: both ESP cases after VXLAN decapsulation
  with fraglist GRO lose all 400 segments (SKB_BAD_GSO), the rest pass.
- this series, the same cases, 1 run, and the whole selftest, 3 runs:
  every case passes.

Changes in v5:
- Patch 1: in xfrm_output(), clear skb->inner_protocol in the crypto
  offload path for a packet that is not encapsulated, so that the tunnel
  and transport mode outputs record its inner headers; after fraglist
  GRO and a decapsulation v4 dropped the ESP packet as SKB_BAD_GSO
  (Sashiko, Willem).
- Patch 2: check the 6in4 outer IDs against the values the sender wrote
  (Sashiko); add ESP cases after VXLAN decapsulation with fraglist GRO
  and in transport mode.
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation keeps the encapsulation
  state of the removed header, with and without this series (Sashiko);
  that is a separate netfilter fix.
- v4: https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/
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
 net/xfrm/xfrm_output.c                        |  20 +
 tools/include/uapi/linux/bpf.h                |  16 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 554 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 494 ++++++++++++++++
 19 files changed, 1132 insertions(+), 40 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.53.0

