Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729615;
	b=bwxAF1DHBC48NWwtL5h7lds92b7ZJ2sdh2uB9TGqsqjlFUBmAF7pT8nuY84Zx4trgg5U
	 r6jycRXR13tJA9VbRM80natUVzRFk0cJv2dgbcV9lP3gKs3CxC2qpGFuoqmCiQbeSmltJ
	 msMbvATohi6voSN6zyoT33mrvtkTXM2BqKIe8JM6r70ACrxn/j9lUioftkruCaVHMCslz
	 l1p6Ulz5f22AacO3kTJL7bcCjsE3I9LoQfNu6mbbA6nNUjn+LzlC2WBEZTfL2+ZG9WLpf
	 niN+wvv0Dg34674LbcLvo0nQ8fY9+IdVCwxpO5BWYIO4jiL/wd5nitJi+Eep6DndY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDD7fJgniBcBD8xpRt1Rp7CwSsu9+otHJryPLOeZLuw=;
	b=iE8sjj7Byn9PvpJEkze/qdc0F69YpiH/nrv93hEb7o+A8PhN8DUp1HnqkG8/FFADQG0L
	 Qe9G4gN73/FtVVEA0lE2NNTpfElZgtXL3KCQl+owD8zcV9WmVpPV/wPPlg511M17nfSTz
	 FMf2HRVMkOcHNDv5Z1/bea0Hlbep49f19OIGpCf9gpiB352A57GcqPsWWR6ERXRt8Mniz
	 V2+yQttV7HOtzf78v5f+jt4TrvzNBOa/T9CY9/xou/uLHaycBrvzv39wQLbu3ihaI6NBh
	 Y5WGOeUbp1xMkQdSSLnNYlo4kCkSASmiI57Bz1GCbMRCgocgTQBmY5AAQO86xu1Rvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqWyqzLs;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC26606A337
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC26606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqWyqzLs
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so3891859eec.1
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729614; x=1798334414; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDD7fJgniBcBD8xpRt1Rp7CwSsu9+otHJryPLOeZLuw=;
        b=iqWyqzLs/nXhP3Xj7nRyfVkpeMqWVpxApzpbMlEmg+iIP9QM75dWBeHVOSmP7PulrD
         Sf4smNMF05ukxsq1LyGASGi+dbnXsAxwHy0uDvEeIvz/N5G753bDSTUh1SafMCAPAGP6
         MpPLI3CTXzBriUDpBjpdjUhwjvP0txO7tfetzaSiO3MDXYjdft80F5B6Qp9zKZr8btsN
         +mQoxhh8t5i948n6BGdOiVFqdihijaaZZCwYNbe8Z6azpleWKt+Is3QToju5xFIrKtCj
         DPoGrKk1YztnqxFzXqPocPLgRsWYW8WQ6x1VDv163w9FmwkbGMFKn7eEu8won3UeM+6j
         J+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729614; x=1798334414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDD7fJgniBcBD8xpRt1Rp7CwSsu9+otHJryPLOeZLuw=;
        b=nlVeP8MXwjzrxe1Nbr2vIJcCUyZtyx7RRcYW7dAHET2Pwx3Zt4kaF4+zLBpKJ2wuYe
         D2dqD5zcSt585Grc5LCAMgwp9AwNZvSlqNDDHI4t5BZ2d4SUvPhWGegd8fwpiuJu1gIh
         iPxarKL45AaPbVuL2B2g+i99iMZsun1mke9q3g8dBNHhfFegdoR3Zt/x+PpJv8pF5/C7
         8KPePoI/eFby9mhkXauf2raUqruYPDgFNGIjRfXv3DvRTEUx5q4wnzq3tgAnPimZmoqn
         6sa27nWJ3fgCJiV71H7ZtNgluojAZTiisuMp9MXCCsEz/R38v7+12i4+/OLXnf2zu7Oo
         CFsA==
X-Forwarded-Encrypted: i=1; AL+hErGrkCnqXGj8QTh1iKcPZp/sNCncDo1+F8NIfroslVtwLHKRyEgZgPt7CqcH1xNk7iMLdYF/Rw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9I8N9FFjnF/RcayGv9Cv6cmYSIAKkWD1ePK6uNPXW5UOVnJ3p
	L0QsSzpwAsmOBX/1tmAXH5tp+YkE8JwfR65NN/6ebAW+GteP6P7RqWRl
X-Gm-Gg: AZFdTZcQ8A4G2KR7W4pct1//SuVUoQEIGM23xbYOWG+rvDjOBU+jrswvsGzPOQ33CJH
	LO8wKuYFuG2v04TTdPP13cLyNZb6Tz0IhEEKVJILOYh0uxnSXq8vgFhe3w0CzbXGcPHm7gIfq/V
	gyATuf4L7uSDT/H3FkLx96Znf/nNkh3Z/O0esAuSd8NxMlxg2XtB/EWaOxjxH+tv6PFYAUcV2bG
	lQRXvOi3JJjEzYsu4omLQjaS+ssMCZByVwYpF6orIbn6TyHSu3K/fc8vkTas0SbehYnagqGfQuN
	gEdz6DeyrB5XMGhKsAR9hNA+tJ0tNhQLZpzu49O+VJH0ylTEBZxx/h82ppVLpNdccKsm78ymAjq
	DLD3SnDn1HAQ1wE1XwRKKEM+Y4nEXp4UDbBKznaae9+B3O8quZCpbnYRpKIXiPvYJ8Cg/2tQ9Io
	GFNMVs6DHcqkiuhQk1cei0Dd+QxKIolil4zkenwSIqz3zKJ/y/EhbTyFN6syXNWvHaUt7SbICiA
	nHxNkmA1VqJEwHzIiMNxGXj3onAdYMKxScL3cAHXEZQj1JBhU7DNba1Vxqs+Ziy1TuoAcheeRiA
	xxC+kxeO4vXKnK++DqD4Vnr47LoP1z1kK5cIaxP1OhufQz41I1qvkDBZkP6dBs2bzUdcdGNq3Uz
	p2KwnuApxHnn9
X-Received: by 2002:a05:7300:6c20:b0:38a:7abd:3c75 with SMTP id 5a478bee46e88-38a9a4d1b14mr4498937eec.28.1797729613663;
        Sat, 19 Dec 2026 17:20:13 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:13 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 0/6] net: clear stale encapsulation metadata after decapsulation
Date: Sun, 20 Dec 2026 10:19:58 +0900
Message-ID: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

Hi,

Decapsulation paths currently clear skb->encapsulation individually while
leaving the associated inner protocol and checksum metadata behind.  A
nested IPIP packet can therefore leave an inner header record pointing
before skb->data.  MPLS push and OVS fragmentation can later consume that
stale record and trigger an out-of-bounds access.  The MPLS forwarding
path had the same problem; that fix, commit add700666e13 ("net: mpls:
clear inner_protocol when mpls_forward() pops the last label"), is in net
now, next to commit 210f0db78707 ("net: mpls: clear stale inner state on
pop").  This series fixes the remaining decapsulation paths.

Ilya suggested replacing the individual bit clears with a generic helper
that invalidates all encapsulation fields which no longer have meaning
after decapsulation.  Patch 1 adds skb_clear_encap(), which clears the
encapsulation and checksum flags and the inner protocol union and its type
discriminator.  It deliberately preserves inner header offsets: a Geneve
GRO hint can expose a remaining nested tunnel whose offsets are still
valid, while the cleared fields keep GSO, checksum offload and MPLS push
from using dormant offsets.  Callers which destroy the referenced bytes
continue to clear the offsets themselves.

Patch 2 converts iptunnel_pull_offloads(), and saves and restores the
inner protocol around the Geneve header pull for the GRO-hint path.
Patches 3 and 4 convert the SRv6/RPL and BPF decapsulation sites.  Patch 5
drops an inactive inner header record whenever a BPF helper pops header
bytes, because a shrink without the L4 or IPXIP decap flags, a 6to4
protocol change, or an SRH shrink does not say which layer it removed.
Patch 6 clears the state where xfrm_input() re-injects a packet after
tunnel, BEET or IP-TFS mode decapsulation.  It touches xfrm, but it needs
the helper from patch 1; Steffen, an ack for taking it through net would
be appreciated.

The OVS fragmentation code that consumes the stale offset is left as is.
Jiri and Ilya asked for the producers to be fixed rather than checks at
the point of use when the same check was proposed for ovs_fragment():
https://lore.kernel.org/all/20261126083218.55429-1-ljp1205831794@gmail.com/
https://lore.kernel.org/netdev/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/

xfrm_output_one() also clears only skb->encapsulation.  It removes no
header and is left out here; Julius Bairaktaris' net-next series clears
inner_protocol on that path:
https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

A reproducer is available on request.

Testing (x86_64 KASAN kernel on net f9586e5537ad, QEMU/KVM):

- The nested-IPIP/OVS/MPLS reproducer completed without a KASAN, warning,
  or crash verdict, and the plain IPIP/GRE sanity test passed.
- The same nested IPIP packet decapsulated by the IPIP xfrm states of two
  IPcomp tunnel-mode SAs instead of ipip devices still hit the KASAN
  out-of-bounds read in prepare_frag() with patches 1-5 and no longer
  does with patch 6.
- Geneve with a GRO hint for a nested VXLAN tunnel, forwarded to a device
  without GSO: a UDP-tunnel GSO packet written to a tap device with a
  virtio net header, and the same flow aggregated by GRO from plain frames
  on a NAPI tap, are both segmented and forwarded as without the series.
- A tc program that strips both IPv4 headers of the nested IPIP packet
  with bpf_skb_adjust_room() and BPF_F_ADJ_ROOM_DECAP_L3_IPV4,
  BPF_F_ADJ_ROOM_DECAP_IPXIP4, or no decap flag no longer reaches the OVS
  out-of-bounds access.

Changes in v4:

- Rebase on net, which now has the MPLS fixes add700666e13 and
  210f0db78707.
- skbuff: add a comment above skb_clear_encap() that a later
  encapsulation sets the protocol type again and that callers which
  destroy the referenced bytes reset the offsets (Hangbin Liu).  Tighten
  the commit message: mpls_gso_segment() checks inner_network_header
  alone, so the cleared fields do not make the offsets inactive
  everywhere; say that the following patches convert the decapsulation
  paths and that xfrm_output_one() is left alone (Sashiko).
- geneve: squash the GRO-hint restore into the ip_tunnel patch, which
  makes it necessary, so the two cannot be backported apart, and restore
  inner_protocol_type as well as the inner protocol, so an
  ENCAP_TYPE_IPPROTO skb keeps its type (Sashiko).
- bpf: split the v3 patch.  Patch 4 keeps the decap-flag and End.DT6
  conversions.  Patch 5 moves the clear of an inactive record from
  bpf_skb_net_shrink() into bpf_skb_net_hdr_pop(), so it also covers
  bpf_skb_change_proto() to IPv4 and bpf_lwt_seg6_adjust_srh() with a
  negative length, and names the commits that added the three helpers
  in Fixes:, including 2be7e212d541 (Sashiko).
- xfrm: new patch 6 for tunnel-mode decapsulation in xfrm_input(),
  reachable with the IPIP states that IPcomp tunnel mode creates
  (Sashiko).
- Not changed: the OVS fragmentation check (see above), and the name of
  the static bpf_skb_clear_encap() in filter.c, which predates this
  series.

Changes in v3:

- geneve: restore the inner protocol the skb carried before decapsulation
  instead of the hinted ethertype.  virtio_net_hdr_tnl_to_skb() gives a
  tun/tap/vhost packet an L3 inner protocol with inner_mac_header equal
  to inner_network_header, and ETH_P_TEB from the hint of a nested VXLAN
  tunnel made software GSO drop it (Sashiko).
- ip_tunnel: Fixes now names a09a4c8dd1ec, which added
  iptunnel_pull_offloads() (Sashiko).  Cc Jesse Gross.
- bpf: drop the inner header record on every shrink of a packet without
  active encapsulation, which also covers shrinks with only the L3 decap
  flags or with no decap flag; bpf_skb_clear_encap() keeps its early
  return.  The commit message no longer says the helper is always called
  for an adjust-room decapsulation (Sashiko).
- Rebase on current net.

Changes in v2:

- Replace the IP tunnel-only change with skb_clear_encap(), as suggested by
  Ilya Maximets.
- Clear the protocol union, protocol type, and encapsulation checksum state
  together with skb->encapsulation while preserving reusable offsets.
- Restore Geneve's hinted inner protocol before re-enabling encapsulation.
- Convert the SRv6/RPL and BPF decapsulation sites found during v1
  review.
- Retest the reproducer and plain tunnel sanity check on the complete series.

v1:
https://lore.kernel.org/netdev/179643988093.2222342.18243841781566981638@gmail.com/
v2:
https://lore.kernel.org/netdev/cover.1797024885.git.kyuwoncho18@gmail.com/
v3:
https://lore.kernel.org/netdev/cover.1797260836.git.kyuwoncho18@gmail.com/

Review of v3:
https://lore.kernel.org/netdev/179752402445.3147.5668784005343265554@kernel.org/
https://lore.kernel.org/netdev/179752402692.3147.14438645344993340274@kernel.org/
https://lore.kernel.org/netdev/179752402947.3147.14305599023090182482@kernel.org/
https://lore.kernel.org/netdev/179752403189.3147.17573078481350931796@kernel.org/
https://lore.kernel.org/netdev/ayCWoKtToenIAVxk@fedora/
https://lore.kernel.org/netdev/ayIhiYjVoJ5KBCHm@fedora/

Review of v2:
https://lore.kernel.org/netdev/179717921980.3136.9828052222336027994@kernel.org/
https://lore.kernel.org/all/sashiko-outbox-266898@kernel.org/
https://lore.kernel.org/netdev/179717922244.3136.9445191879335004441@kernel.org/

Review of v1:
https://lore.kernel.org/netdev/20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb/
https://lore.kernel.org/netdev/dd35cd1e-731a-4305-93df-7f91ed280532@ovn.org/
https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

ChoKyuWon (4):
  ip_tunnel: clear encapsulation metadata on decapsulation
  bpf: clear encapsulation metadata after decapsulation
  bpf: drop a stale inner header record when popping header bytes
  xfrm: clear encapsulation metadata after tunnel mode decapsulation

Kyuwon Cho (2):
  skbuff: add skb_clear_encap()
  ipv6: clear encapsulation metadata after SRH decapsulation

 drivers/net/geneve.c     | 14 ++++++++++----
 include/linux/skbuff.h   | 14 ++++++++++++++
 include/net/ip_tunnels.h |  2 +-
 net/core/filter.c        |  6 ++++--
 net/core/skbuff.c        |  3 +--
 net/ipv6/exthdrs.c       |  4 ++--
 net/xfrm/xfrm_input.c    |  1 +
 7 files changed, 33 insertions(+), 11 deletions(-)

-- 
2.43.0

