Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589365;
	b=Q3dpLAJssdA3ntef2f+/FGD8jJS3vg/+tM8rY+k45+TPsWAr4C/x/dXo1qtIZcisQbkz
	 wmmgJS+a6UX4Crb1XTLIU6FN03GyRxNhA8bE6M8WVBmV7QLg3w1eA4E7+LqjYFMQ6LMiB
	 V2HyNM+lN/fvFCDMpbAa15cWvxWTNHhzihEWe14tDGHCMMjqnsVmI+mK3/CLjBcwkIXus
	 RdfdLrvJBpn40flxFQ6l0DNddu13f574Ink09nMjA+4dKUYUZgZXB386TOXAImLuSgmFJ
	 EcTmibEq+zfrTbhO2uKn1JI0OtJQHWSFrWS3MYL+ruEpYWT7lhzFlVpzaa8s2YiQ7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
	b=qph0DmXbIdz7n/3Blwr+KfO+zpmEq4KQRNNsd1NaEz+QhT/NAvELb94zPhHbpxocfvgL
	 8EXGhH+tLtKA05MMbA56oA7+/9E27rtigKETUpeGDOZ6OpQ1wq7kp9bfai/QfNSdBLFBY
	 sInV2/y5J3sAjK7yNMIbWLjfT3Jan+VBZL64oJUKFoOcgvWUDLFq8PkTnjUT7SMCqxkmg
	 XxTcrfnLhLdMqpi/kG2vUVT+pJFsFuhxJAFHVh6T9bq7F6t1Db7Gwhs7yzr7QhINqMLSn
	 +LGO0h5KrPfwlmq2MS3ajbH86iKm/NUYdt+xoAjaW9sgEjTfxay8NZDoCbVw4TKyp4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Q1bb2HHz;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE977606A33D
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 10:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE977606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Q1bb2HHz
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so684714a12.1
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 02:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589363; x=1798194163; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=Q1bb2HHz/pBjThxTgigSGDMKodvoqfihtFHKzqj6u79dOSbxc1qkUhiXrEgvw0uu3n
         2+t5i5gWaV/1GTYYrymRtvpp6B6oMHRnUMjRfnNEuHG2wA5Iqvwp4sD0vND1n0ZKZRT5
         IjolVsMQus3pCeg4vD/WEhHX8sJc85tULEOzmg8+LfJiCZFsnGqiq4bkUMFX8c+kDSRC
         twB9x08P6QLAM68nAPmwKU6YMCKV/e9uC8JN2khFxj3+EoBQvURBRaOYnw5IDj+PX0e4
         Av8AQ5xpexNftZavx/GNEBoyBEQ6U8u8FFkvzNi9+9RZtrokYgNgXq/i5SOptnX0XxWm
         XN/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589363; x=1798194163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=Yzg4mYSjUN0t6KaX2Y6WsJTXbUQYe/9uE6dXNSCxCiYTGRIQ5eUhTaUypRxy5GDkms
         woGxPEubGJKZfpbu7tiq/+CEoi2As0iX1DmzKNwOIqBRZocoDTBCpAGZl/oqdZAKJ4js
         eLF4e+LSMtY96nvTWeCZ/8jFD9dYwYmFoUSElD3cRWPIauz0gs/UxZE5+knKByPK6IAc
         nk2DeF1iiRkGs9b0rRMprKY9jECXHWZ6PCTKT5GhXU9kxpsixu8q+9gf+v6T1VFwc23i
         fqL5x2m9rKEAdm0tZHcz/Ed/qEM888NfuAotZKYXIoyXVzo7RTjXDQNMxjyY6ioOLetE
         3uaA==
X-Forwarded-Encrypted: i=1; AL+hErFDqu9mBPNrGDmSFb9Kr23/HwfygslcL7wQIIULm+Kh9hjpKPSBUX0vyFnggHjGoNeEQUcDMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+/lt354R+sAeuUXo8g4rd3Z43APhDLY+29r3NQW8ZQdCV/YI5
	2QsEUmgxI9h7PdBhz3kjAM7LyuYu/FhO8QDRLD5AdWR6Q1nt+DgKuWsLVEW08ODEfA==
X-Gm-Gg: AZFdTZdUpOMeXhqFOTjW6KtRSZyVj/96bQpSGWcJRtzackjjRrgeRhrMe0Sfam6lyql
	oReGrPkNYo4/60szxo6w8RUPqizJW6BBYRNqcEd4DisFIFYolCM3qQoNarkM1xkOS3TQtwvrN+K
	ZSfXsubDK/SKkBKbapNCabcQ0XyrL4OMn5vpVBoYL+k/J/ZCEBmdw3n7GluEbiOAoMceNy+8/QL
	OEJKbTWJ45L8V2ZA4Pg+uiyAZX4GJ4EciAqz3XK13W687+gAOLCwiX9s1R87byWKsLL2K4sSSVA
	JIB3MZJ6JnXZkzfsVq3HQWoLhRaBeRiCAUik+hiJfFic0dsRypEd8BxiTqHXH6nS1lQnlBLNwRu
	ZDGsoe9y+8ewWyQunEoiJuKanMUtFuKENgSz5qnzQGOXb/qSsUZkxNoCCRDQUlJOTlOKUvMoomQ
	EbRFZOfmZVTwpfr+00zy72ysgXLNUzWLER1CgicW/K/1jGt/OQZYfkZ0V93rYthnx6/C9yonJyl
	/lKkU6S1Je1MJS8Pa2E9j8CladwCfjnCLaSVFOSE1nZEBwFSXeTxo1Pp7MyawGXLItMNi7urkUK
	Z2oTXvRoCUs2xWU3BVzCysx839wfi2EbEdvfYl5Ii+4BXMiOmejbsXtwmxhCoojrPZ3vCN6wCL1
	b/1SYnncmwKGON2biV5iqHxG7KawyOmDKyf0lyJgQ6MtRLyKkxg7wQIB9B48AweSUFIuRyAabr5
	u2Y8Q7vJ0qtUAVJ4g+HL4CL1rDIfwfHeM910hh2ZPdACX4ZF6BkvoA/fQg6PcPmeHTIlSfLJHGi
	cmBL+bUQXgxu2VvH2KQVIB6+Ab+HViD3WLLTapXcjCzuu/ko76liVGZOtehoUYM9YOW5ONpea/D
	iBRw5RLFh3XpDXLp2bFGqWcY2LzIBPNRO4U=
X-Received: by 2002:a05:6402:4288:b0:6bd:37e2:d068 with SMTP id 4fb4d7f45d1cf-6cb35293cbcmr2868746a12.8.1797589363010;
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:41 -0800 (PST)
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
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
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
Subject: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri, 18 Dec 2026 11:22:38 +0100
Message-ID: <20261218102241.3268842-1-julius@bairaktaris.de>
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

Patch 2 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer when
they remove one; at the network layer bpf_skb_adjust_room() keeps the
outer header and hands its flag to SKB_GSO_TCP_FIXEDID once the packet
is no longer encapsulated. ESP transport mode with crypto offload, which
keeps the IPv4 header, and BEET mode over IPv4, which keeps its ID, copy
the inner flag to the outer one. GRO of an IPv6 stream in an IPv4 tunnel
sets the outer flag as it does for an IPv4 stream, and xfrm_output() no
longer treats a decapsulated packet as an encapsulated one. Two flags
cannot describe the middle header of a packet with three IPv4 headers:
software segmentation uses SKB_GSO_TCP_FIXEDID for it, as it used
SKB_GSO_TCP_FIXEDID_INNER before, and geneve sets the outer flag for the
nested header its GRO hint decapsulation leaves outermost in a TCP
packet, whose ID GRO and segmentation keep fixed. Patch 3 adds a
selftest.

Patch 1 makes the xfrm output path expand a header-cloned head before it
writes to it: the mode and ESP outputs rewrote such a packet under its
clone, which a packet socket on an xfrm interface then read, and the
crypto offload path changes gso_type in the shared info, which it
already did for SKB_GSO_ESP and which patch 2 does for the outer flag as
well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM, netdevsim for ESP offload, no hardware), the
selftest with 29 cases of 400 segments each, on net-next d3b2e59b37b1d:
- v7, the ESP cases, 1 run: the new BEET mode case after VXLAN
  decapsulation with fixed inner IDs fails, 389 of 400 inner IDs
  renumbered; the other ESP cases pass.
- this series, the whole selftest, 3 runs: every case passes.
Two harnesses beside the selftest, on v7 and on this series, 1 run
each:
- A plain TCP stream with fixed IDs whose room behind the IPv4 header a
  tc BPF program grows and shrinks again with bpf_skb_adjust_room() at
  the network layer, the shrink with BPF_F_ADJ_ROOM_DECAP_IPXIP4,
  forwarded with software segmentation: with v7 the 400 segments carry
  40 distinct IDs; with this series 1.
- An IPv6 TCP stream in VXLAN in geneve with GRO hints, merged by GRO
  and forwarded after the geneve decapsulation with software
  segmentation: with v7 393 VXLAN packets carry 393 distinct outer IDs;
  with this series 662 packets carry 103, one per merged packet, as
  they did on the wire.

Changes in v8:
- Patch 1: expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space(), once, instead of uncloning it first (Sashiko).
- Patch 2: xfrm_output() copies the inner flag to the outer one for
  BEET mode over IPv4 as well, which gives its new header the ID of the
  old one; geneve sets the outer flag for the nested header of a
  TCP packet without looking at SKB_GSO_TCP_FIXEDID, which describes
  the innermost header; bpf_skb_adjust_room() at the network layer
  moves the outer flag only for a packet that is still encapsulated
  (Sashiko).
- Patch 3: retry poll() on EINTR and fail on other errors; set RESULT
  before the EXIT trap; add ESP BEET mode cases after VXLAN
  decapsulation (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
- v7: https://lore.kernel.org/netdev/20261212162501.3576906-1-julius@bairaktaris.de/

Changes in v7:
- Patch 1: expand a header-cloned head in xfrm_skb_check_space(), before
  the mode and ESP outputs write to it, and unclone the GSO packet of the
  crypto offload path after the xfrm_output_gso() return (Sashiko).
- Patch 2: geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of
  setting it for every TCP GSO packet; bpf_skb_adjust_room() at the
  network layer moves the outer flag to SKB_GSO_TCP_FIXEDID instead of
  clearing it; the outer flag copy in xfrm_output() is for transport mode
  only; the flowtable's tunnel pop is named in the message (Sashiko).
- Patch 3: build and parse the headers without unaligned accesses; wait
  for the receiver before writing a timeout message; skip the ESP cases
  when the netdevsim ports cannot be linked; handle "none" in capture()
  (Sashiko).
- Rebased onto net-next 82560a7ce5dd7.
- v6: https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

Changes in v6:
- New patch 1: unclone the header of a GSO packet in the crypto offload
  path of xfrm_output() before gso_type is changed (Sashiko).
- Patch 2: its write of the outer flag in that path now comes after the
  unclone; geneve sets the outer flag for the nested IPv4 header that
  its GRO hint decapsulation leaves outermost.
- Patch 3: compare each inner ID with the one the sender wrote for that
  segment; add ESP cases with fixed IDs in the VXLAN header, which catch
  a decapsulation that keeps the outer flag; give every skip its reason;
  open the packet socket without a protocol and bind the receiver only
  (Sashiko).
- Rebased onto net-next 76c4fde24582.
- v5: https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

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

Julius Bairaktaris (3):
  xfrm: make the head private before the output path writes to it
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   9 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  17 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  10 +
 net/core/filter.c                             |  27 +-
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  40 +-
 tools/include/uapi/linux/bpf.h                |  10 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 579 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 536 ++++++++++++++++
 20 files changed, 1254 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

