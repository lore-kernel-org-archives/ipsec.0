Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860533;
	b=rUqE6DkzJDTzdmnGGUhuXYffy2wH+VqhN5c+UCILaVbDbLc9tyAAOFdRtVxqGeaKBi/0
	 fsHhUt/pK569xa6hmBNe50x6SRDPPbo46eaeab9rJ4mE0kB62f+UzntcOq38tzj2n6AkY
	 8UuSLR2YZi1DjfoJqKVRuRb1QnHmTt7gn2lA5/MBLylpowPb/xJy8JHU6oKraB5fIXJZz
	 AqSokTnW4lqxvW/Y9abayiMx3vKBEqjK5804CkNhDN1XEUKcgj7i4RTIBRkYmriRrhv+1
	 KiupMIftxw3gnbACb2BveKCRC/UZXNEXkIGYLmC+a8U0fHpK61YIiphyG9l5G9JFSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860533;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=jeGxn1+3diYvfN2EqJRekp7DtRCbkzRD9WeHUcZrIIo=;
	b=uFWoXyWi+tx4CiymjeZiq1JdzdGGTL9rqvDpAcYk/tWYuV8dKnkEDL65b0N7z+/ZPtnK
	 /s60wzQF2PvpZL1RKPElIiJmDR0Bql/2z4AolDb0lm1WQcAouT0kpfJH0sLHRXbpa0TGr
	 1RzwMwYFhoNRiQtabNC7jAzWBshS1+YrVbX+uO2zD+jae0XsjQ/NCIRlLhaZOX2sfNWPn
	 tbUK7Cd3aboX0+4Kn+LZkQ5tzH9pcs6xSbu+ffe6Wk8IP98kKb2t1NugrmM5hY/hvSqKd
	 RvjiQak6WFAl3PfZgxj9oZiRlQWf/PoLUhL+DZn+bVhaZj4a2+2UesDN1LtTpcc/SIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=VP4++XgC;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9894606A333
	for <ipsec@lists.linux.dev>; Mon, 21 Dec 2026 13:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9894606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=VP4++XgC
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtKDq40SkzKqcl;
	Mon, 21 Dec 2026 14:42:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797860523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jeGxn1+3diYvfN2EqJRekp7DtRCbkzRD9WeHUcZrIIo=;
	b=VP4++XgCxJsTTPSC0b+VLsfGUB5hVFrEUc9vnse+Ubr0XoKr6QpLmFBlKDP+SwbnJkFDNx
	2QuD2QMPzR/bYVG9pmSbCi++0isU+8f6krcXLPmvTt7ifX1ERms+Ka6vHEHQnFPdxTu02r
	9NI0At+hJS5jsFOmhiJzLZi3XGm6kLQbtkLqoDslRvPcLpikasbmFacv13U30mUJsMgAiS
	ggnxBMUA0XS/331htMe8Jlih74hogEnhhx3ey+vSjG6g10GTI2stkKSNJipRjQB0T4NJXQ
	3BmT82NAaw6CIsEA6xndV8RpwZGUuur38gI6ngR4TBh9ODrsTdiwMlmY7d4hmQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Antony Antony <antony.antony@secunet.com>,
	Mark Gray <mark.d.gray@redhat.com>,
	Qiuyu Xiao <qiuyu.xiao.qyx@gmail.com>,
	Beniamino Galvani <b.galvani@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Enno Richter <enno@nerdworks.de>
Subject: Re: [PATCH net v2 2/2] geneve: avoid emitting outer source port equal to destination port
Date: Mon, 21 Dec 2026 14:41:57 +0100
Message-ID: <20261221134157.14895-1-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
References: <20261220053559.16002-1-enno@nerdworks.de> <20261220053559.16002-3-enno@nerdworks.de> <70e8cd42-966d-4a7b-b280-b53b6d6f7f5c@redhat.com>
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
X-Rspamd-Queue-Id: 4jtKDq40SkzKqcl

On Mon, Dec 21, 2026 at 10:32:50AM +0100, Paolo Abeni wrote:
> A couple of questions here:
> 
> - On top of this patch, is patch 1/2 still required to address your use case?
> It looks like that the problematic sport/dport pair will never be picked with
> this patch.

No, for the OVS/OVN Geneve (UDP/6081) + Libreswan use case specifically,
patch 2/2 alone is sufficient: once Geneve never emits sport == 6081,
outbound packets never match Libreswan's -in-1 ('sport 6081') policy and
dst_cache is never poisoned, eliminating both XfrmInTmplMismatch and
XfrmInStateMismatch.

There is also an explicit trade-off with patch 1/2 in its v2 form:
because Libreswan installs the unused 'dir out proto udp sport 6081'
policy on every OVS IPsec node, patch 1/2 ends up bypassing dst_cache
for all OVS/OVN IPsec Geneve packets even when patch 2/2 ensures
sport == 6081 can never occur.

Patch 1/2 was kept because it fixes a separate, general bug in
udp_tunnel_dst_lookup() / udp_tunnel6_dst_lookup() (affecting Geneve,
VXLAN, and bareudp) whenever any real outbound sport-selective XFRM
policy is configured (e.g., 'sport P -> ESP', 'sport P allow' above
'dport -> ESP', or 'sport P block' / alternate SA above 'dport -> ESP'),
where inner-flow hashing can otherwise poison dst_cache into cleartext
leaks or policy bypasses.

If you prefer keeping the two decoupled (and avoiding the dst_cache
bypass on OVS/Libreswan deployments), I am happy to split them and send
patch 2/2 standalone while handling patch 1/2 separately.

> - Do I read correctly, or setting a tighter geneve configuration would avoid
> the issue, too? That could be done by supporting  IFLA_GENEVE_PORT_RANGE with
> iproute2, or switching to ynl to configure the geneve tunnel.

Yes, on kernels >= v6.15, setting IFLA_GENEVE_PORT_RANGE to exclude
6081 (for example, ip_local_port_range, matching VXLAN's default) would
also avoid the collision.

However, relying on userspace IFLA_GENEVE_PORT_RANGE alone leaves a few
practical gaps:

1. In OVS/OVN deployments, genev_sys_6081 is created directly by
   ovs-vswitchd via netlink (lib/dpif-netlink-rtnl.c, passing only
   IFLA_GENEVE_COLLECT_METADATA, IFLA_GENEVE_UDP_ZERO_CSUM6_RX, and
   IFLA_GENEVE_PORT), not via iproute2 or ynl.
2. IFLA_GENEVE_PORT_RANGE was only added in v6.15 (commit e1f95b1992b8),
   so existing stable/LTS kernels (5.15, 6.1, 6.6, 6.12) and enterprise
   kernels (e.g. RHEL 9 / 5.14, where we hit this in production on
   OpenShift 4.21) hardcode 1..USHRT_MAX and have no netlink knob to
   narrow the source port range.
3. Unlike VXLAN (which defaults to ip_local_port_range and naturally
   excludes its IANA port 4789), Geneve's kernel default of 1..65535
   includes its own IANA dstport (6081), so any default-configured
   Geneve tunnel over transport-mode IPsec hits this out of the box.

Avoiding sport == tp_dst in drivers/net/geneve.c makes the default safe
for all callers (OVS, Cilium, iproute2, ynl) and backports cleanly to
older stable kernels without needing UAPI or userspace changes.

Thanks,
Enno
