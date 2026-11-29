Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927820;
	b=rosqRR7bnUhRQcACGVBVGJmpRDSeoOaukR/0k3sNRUKj2eXc6wP7U8/X3qEOPMyAbQ3o
	 TiI2AlbxZPUBKm4UvjitpuvdaMAu79bRqA20Yw6/GM1VPq2NARGck9cn9i63z0zzJkDVT
	 N4Ays7w3+HMJ+TefruO2YD6BWwO/tQK6Y7+5IFashzdeZ915yAKqkj2D18L9OozHTw91k
	 I25DMr8yzqfPpJJtrPd9ZcV8G+LTfa9KR1Myhql8y+zqxYku3n8sOwOKA+exWwLZXLHEA
	 Qm4OzYGdGkQmqNGF6G32mSRV4OtZYkI/KpdVy2MYZHVmrVSrX0EvbDY5Zs9HObJvscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/I7QzYaCpA385xuTDbtpL/bnc6KWg6F4TZr4h0xzsHs=;
	b=AOZ4x2bzUyvtZXd6xE7nw/qh6qTGNuAgBEJmql8gpocEG4Nj61aS6TpxNXJzuLuVK4gD
	 myKTUPwWFcDGdXGx4Jwr+zS8M4zA1WzD9cPmLPLM6lYXTf2qeaXBooDXDrnMwsU+MMJBh
	 l7IvHIVQTEBzheIrQmtdCpr3CwrWSTFeC4TNM4K0i9lXJwOcDelzKmyBywHhYA656151L
	 JwCEM3wYqB5Cqa9Mc/0x3r4KAaUzk/F+K3ioKmEvYnYlATyqi+beYYPoyk+Dby9RuTQUv
	 0VNgQKoufjXjtqz1r4YNe9ZC/EgPkXb0o06gr5rk0BKd+YZP76jN1iCwPuG/UuU2W5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YuEMPT5i;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157B7606A6AB
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 04:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157B7606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YuEMPT5i
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3863db981d4so13275242eec.0
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 20:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927819; x=1796532619; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/I7QzYaCpA385xuTDbtpL/bnc6KWg6F4TZr4h0xzsHs=;
        b=YuEMPT5ihUT8XIoq020RgAasQhPTix+EpmMbVwYPU0r76RmEAtbcmJgkLTbVaPposk
         z1u1GcbljtAAh7fhy4AI+G4noYMco4mmflGzbyRC0D1lc4nIX7lwKAO49Im/tapwcVPN
         9jHV9OFLFUTpLRtW2e0hYY+qvioMCiM2f3Abt36S5OI5Dsk6IHBOrcMu/JeWUD0YeiJ7
         homkS0cBsR5dDCU56R8NavZb2oQuGozLov0bzoZeKrWxAkrrXjo6/3DDQ/BKUgMmFH6A
         +wvImqm0cm2075ixFy0ETxiylrCYKoSL8OtuorVWddZWrRz8V6rMfDV+f2JKpFh2RmyE
         8O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927819; x=1796532619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/I7QzYaCpA385xuTDbtpL/bnc6KWg6F4TZr4h0xzsHs=;
        b=dM3GaPxIY3FlmH1of81CXxpKV4+J1OW1CiG0tQvyNnY55M8sTQgPo3hI+/0QwbCyaj
         qsHIekdMl0f1eNc7cqtX29ABmSfo9L36sGGqWh1XmKDyrbOK6RM3w/fEYpLx/K7OOq+K
         9zWwG+iL42apoMmXPppz1tat9igZmsKZG2d6/nSp4+6fbFu8AUNG7qJ7aHuw1WNHyxnV
         rjlgTJetzZJ7Bu/SwAucg0Tlaxt25z7k6YirLJT3sojhIOHofjDpSkwbOqYe+77XzR+F
         hsW1/Gkojgo6qMJ5u3whFxbXjWdVXJKSlbAqBC7bFn/VYQsxm1E6G3W2R1ZkRSxu6KQ7
         Y/NA==
X-Forwarded-Encrypted: i=1; AL+hErFcqjuVMNSHG9onrTMktXPS0wbXuCS1h8ExkfYS3nfTZmYGkNxfaACofytFElEIKp9PvAp8+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Dvbt8KE+oRjX86n/Lttbej9a5xh3BqcobbQQNuTx6oTgzqhmJ
	oG/HNhJxLHLiD5YzsOBiewxYm2+BLd5X4eApx73BI/9nhdc4LeVzh11bBvnIoOvSWWPXP46/I6X
	7NOblQJC1H/tq04Vv0uvvpvtEVOk+Jz/zHYe46HJdbpLtvjBgp3tw
X-Gm-Gg: AZFdTZdYGPBkXkxXDPxLWuRvxTpLbTAWRwUbu56FvMp5wvzYqw50yriTSYuEWR/lO8f
	d3XvdtlPYzhlzi6bUGGM9UaBC5PhV3yjMyRRB9burIp88HnDiVyJVN+OcCPNw0tnzHXINfb1uZb
	hySCz5pTEbJmdMj1LHmHID2ygDET3RByMEak7nFu8dRs9hNud2GrwEDZCsfs3M9CHJz6Z1t+L2O
	izABG5/84LA0o1YGN1U+vrZI1SrySLdspx1od4MWsVy4o9DjxpL3QOhXdjzcy/7I/KntKn4UMlY
	Joeo2H2jDexSUgXxGkhXTR1SAlGnt/4q8PMFl1G/okstioEGhqZ0iUqRwP8hqeRaMuR1x4JWak9
	rM04RUZ5PMDktDvUlwIQdMBJQUMY=
X-Received: by 2002:a05:7300:1c1b:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-3869d313208mr22607965eec.0.1795927819364;
        Sat, 28 Nov 2026 20:50:19 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:19 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 3/3] xfrm: iptfs: keep outer packets within pkt_size
Date: Sat, 28 Nov 2026 21:50:11 -0700
Message-ID: <d72476bc-56b1-4d0a-8e1b-e21107a51564@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

XFRMA_IPTFS_PKT_SIZE is the size of the outer packet, but
iptfs_user_init() turns it into a data budget by taking away only
header_len, not ESP's padding, trailer and ICV. Full outer packets are
therefore larger than pkt_size, 1020 bytes for 1000 with AES-GCM, and
on a path that pkt_size was set to fit, for example one that filters
ICMP, they are dropped without a trace. The budget is also kept when
the SA is migrated to another family or encapsulation, which changes
header_len: moving it to IPv6 adds another 20 bytes.

Drop payload_mtu, convert pkt_size with __iptfs_get_inner_mtu() each
time it is used, and refuse a pkt_size that leaves no room for data.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master, without kernel
changes: with AES-GCM and a pkt_size of 1000, none of 200 forwarded
datagrams crossed a router whose next link has an MTU of 1000 and
which sends no ICMP errors, and a pkt_size of 50 was accepted.
Tested: with this patch all 200 cross and a pkt_size of 50 is refused.
The migration case was tested with a KUnit case of my own, not posted.
Not tested: hardware ESP offload, the existing net selftests.

 net/xfrm/xfrm_iptfs.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index bd4d445428d6c..49b761d0a6be1 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -133,7 +133,6 @@ struct skb_wseq {
  * @init_delay_ns: nanoseconds to wait to send initial IPTFS packet.
  * @iptfs_timer: output timer.
  * @iptfs_settime: time the output timer was set.
- * @payload_mtu: max payload size.
  * @w_seq_set: true after first seq received.
  * @w_wantseq: waiting for this seq number as next to process (in order).
  * @w_saved: the saved buf array (reorder window).
@@ -158,7 +157,6 @@ struct xfrm_iptfs_data {
 	u64 init_delay_ns;	    /* nanoseconds */
 	struct hrtimer iptfs_timer; /* output timer */
 	time64_t iptfs_settime;	    /* time timer was set */
-	u32 payload_mtu;	    /* max payload size */
 
 	/* Tunnel input reordering */
 	bool w_seq_set;		  /* true after first seq received */
@@ -1804,11 +1802,13 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 			      struct sk_buff *skb)
 {
 	struct xfrm_dst *xdst = (struct xfrm_dst *)skb_dst(skb);
-	u32 payload_mtu = xtfs->payload_mtu;
 	u32 pmtu = __iptfs_get_inner_mtu(x, xdst->child_mtu_cached);
 
-	if (payload_mtu && payload_mtu < pmtu)
-		pmtu = payload_mtu;
+	/* Converted here rather than once, as migration can change
+	 * header_len.
+	 */
+	if (xtfs->cfg.pkt_size)
+		pmtu = min(pmtu, __iptfs_get_inner_mtu(x, xtfs->cfg.pkt_size));
 
 	return pmtu;
 }
@@ -2574,13 +2574,12 @@ static int iptfs_user_init(struct net *net, struct xfrm_state *x,
 	}
 	if (attrs[XFRMA_IPTFS_PKT_SIZE]) {
 		xc->pkt_size = nla_get_u32(attrs[XFRMA_IPTFS_PKT_SIZE]);
-		if (!xc->pkt_size) {
-			xtfs->payload_mtu = 0;
-		} else if (xc->pkt_size > x->props.header_len) {
-			xtfs->payload_mtu = xc->pkt_size - x->props.header_len;
-		} else {
+		/* pkt_size is the whole outer packet, ESP padding, trailer
+		 * and ICV included; iptfs_get_cur_pmtu() converts it.
+		 */
+		if (xc->pkt_size && !__iptfs_get_inner_mtu(x, xc->pkt_size)) {
 			NL_SET_ERR_MSG(extack,
-				       "Packet size must be 0 or greater than IPTFS/ESP header length");
+				       "Packet size must be 0 or greater than IPTFS/ESP overhead");
 			return -EINVAL;
 		}
 	}
-- 
2.53.0

