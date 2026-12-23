Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031942;
	b=5NxB02wkgiTMajQ/9+U1ejJlXy9fxSHHgmDE9I9rrcVTQnY8S3lq//lPykD5tlHO5TUG
	 WYuQDTqyXz9gsxjOQ5yw6f6TNkVXET7rX21Rm0Z0nlV8hinE4joRhI6ECNPlbMmAtwSAK
	 vRzoG6wk2IHLl7sUO8T/Vt8g99+SGoFC8BwnMJ4C5H9Vg+3RX8rig21gp+hfSku2Vsosa
	 Y13DEW2blCHoHOuagYcFuGjhB/DHnqSolUKMFrveujcuCm+xDOeLVcl4NU1afNuE/s443
	 LttoOsvNC9IO7r0ob/N5HreJU0Oe8Gow2uW2I0pqZ3+Z7nSSQFeB2K16eFcFhHQ/Zow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
	b=P+hM4QUwi40SdY2j2I5uLSmktDePIl+NaL11cZfgvstCCqiVWsN0ChIBn8wBSNmFabFN
	 FpzQMF/eI7zQ1DfQKdFkuY8JdsOE2NhqqO8HrHx+YPy1SG9bJwgDsLstVGKy4nDry1+Pi
	 CDKRl39fKqRd+KHiupq0LvS8dn1M3qtxPsoRIVWPCEspvHaTH5tyBZFJeA8wmoHsXUIvI
	 6LPXNJ5v1u5kLjK+V75W/h8K38xZv/xxc8hAM87DN1XsmVCPzMDIfHBnq8FqVxOhWCfdx
	 e7/44e2ixBWs+orikzdAgZYhbdLW5XdTyiOia4kepyOPFYLGMyWpfGXCeDy5OmXj3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b="tNZr/fPW";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70511606A333
	for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 13:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70511606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=tNZr/fPW
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560910df2e6so16891401cf.2
        for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 05:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798031940; x=1798636740; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
        b=tNZr/fPWNqtLwhvleDR65JtNZH3Eifh3wYYGyCGTYUU1J0fdO8Ypxdut164Adoh8gr
         CbAvQwO+/4WgauOva7m6Tv4mbpRf2gixPIfF79KtqbpGla9lTYyNdDgLZPoAPSLpDvkx
         hq/t/lomptut7lgznGSZpUfVTE8nu7UgKquJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031940; x=1798636740;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W5GE2cQamTc6rKPrY7R2LJONpDx9bTI6hrhnpShiqfI=;
        b=lKcucTCeXcZ8wOFDLIjVk+lXtzFW2YCHipzcSdBdJ872CpdYcAuMHBdVyJ2wLthDLV
         uW+qKmEcE4eXD81GRLA9BO9yqo2/BqnSN9xIB89kgQsflzWQd1b2cr4RejfqXAKtNOCo
         dcAyT8+r26UpzpsDFrOnVEKz31KAxYWRcinVgTJzVv11J1YAxvCSVg8ac5f7UyA2+wzR
         xFylpL1oMaghWjESE7AcNsqJl+uGeQtQCmhyZiCFdlhPBef+BAM7bfTnjKtd/TmneYYo
         7dYjXDng/83/lAlXuR6Fh//0kwFZJ+HD9lZJ3uOI+FfTx1pu8HA5r4nKF2puttYmXBwY
         VXRQ==
X-Forwarded-Encrypted: i=1; AL+hErHYqj82gs32OywuTIBJlOIWM1Frnx+ZTPoFOm2TlDO7nV1Z/ic5VCDj66ko6p7eGrYTspK/kw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE00qBh8BtRYgP3mNezzKRTS5mZfXd0ywDBcGQKtK0hLrDvLFRw
	fTXAJu8Th4ltLBSl0aMExGpiGjHv9mNFnoRm5Mo1HowV19stnHLVnsrTwaWf7jbADg==
X-Gm-Gg: AZFdTZfzIbtuyQ5g+6x+CUGuK+/ooIzGdI1Lh5ICE52jnD579FRzGXyhhB81ENDtTq5
	IzPmbTpL3i4PCG1xlcSD/8tFKja1KMrnrYlPEru2FXyEDr6m0LszzYwKmpBF6R/PdmgeqSAMTlc
	JQBXLJH8bHwlYyiSopa97TVztEMeQrfDe4iXyOy/lc1Nz17fjCu1+W3Vp+g9yy32JUPmoSgnzX4
	FwMVEoGeOYzoPmxnp7NQRC+ACEgxCrCG2g/1E4mDUicPwS0Yh8ys40oPdUd2bB6gIle2LuiUcLt
	+02Ia01xhMfwJGsEhMwoesm5equAhFHkxgnqW7twX564rrX6ahjK0NZaINeupgDhkzJUl+s+xar
	3MsnwQSRmN8sY5X27orhvSuhck11p8Wk1jvFdBfuwHG0roa8cVE8pICads93eNcUZ7yfNAKwsnd
	/sfOTa2XqOUrWuSASEUsbeym9lrJxQe526IfEE6ey3Y3WyniLDhxwaxq0gEvJDTQ8ezt5sQbtsH
	Gnnt+LT9GDFE9aTZkeTDD5eDuxJ0EYiIz3ULoE6U6Xm+ZA0xNqrcsTR4EVOQKG773qWRbKCpQjY
	EuJKejXqGf8zYVoW3NweNRS8Y9MssLKE1DR+/SL0lyjCkJm0toKdB1q1g3CQbz3ua+HYIMcDH0l
	FE+jx0KmQassuPRh2Vp5fO3cAm0wihRYmSr5IYo7DIKOgAoAadHvd9QwAPzsO9caeAcQuzgUbak
	KY4rqKBGPSXzwhQPseLu/5gvXo48zx6+QagpT+WpbxK8ay9K7Ov6pqhwnI2SM7e2hMipJLv5z7n
	C/NVjJORCxx
X-Received: by 2002:a05:622a:38d:b0:560:33c8:db01 with SMTP id d75a77b69052e-5608f45e178mr92260381cf.15.1798031940284;
        Wed, 23 Dec 2026 05:19:00 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm119278621cf.27.2026.12.23.05.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:18:59 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Willem de Bruijn <willemb@google.com>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?=EC=8B=A0=EC=8A=B9=EB=AF=BC?= <guncraft2000@naver.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Davide Caratti <dcaratti@redhat.com>,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: act_mirred: clear secpath on egress to ingress reinjection
Date: Wed, 23 Dec 2026 08:18:44 -0500
Message-ID: <QDISC-FEVZ.v1.r0.20261223070124-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported by 신승민 <guncraft2000@naver.com> with a reproducer, which was
verified in our test environment.

tcf_mirred_to_dev() reinjects a clone of an already-decapsulated skb with
netif_rx() for an egress to ingress action.  That transition drops the dst
and resets conntrack, but keeps the source namespace's XFRM secpath.  The
secpath holds a reference on the xfrm_state used to decapsulate the
packet, and that state belongs to the source netns.

If the target device moves to another netns while the clone is queued in
the backlog, receive dispatch can enqueue the clone on a wildcard
AF_PACKET socket in the new netns.  The socket queue then owns the skb
while its secpath still pins an xfrm_state whose xs_net points at the old
netns.  The old netns can complete XFRM per-net teardown before the socket
releases the state, so closing the socket later reaches
xfrm6_tunnel_destroy() from xfrm_state_gc_task and walks the freed per-net
tunnel-SPI tables.

Drop the secpath together with the dst at the egress to ingress boundary,
so the reinjection no longer carries an active secpath into the receive
path.  When the clone shares its extension chunk with another active
extension, split the chunk before deleting the secpath so the delete
releases this skb's xfrm_state references; if that split fails, drop the
clone.  xfrmi_scrub_packet() calls the same helper for its cross-netns
scrub, which runs on transmit when xi->net differs from dev_net(dev) and
on receive when xnet is set.  This is narrower than skb_scrub_packet(),
which drops the whole extension allocation bar its SKB_EXT_PSP carve-out.

The clear is unconditional because the target device can move after the
clone is queued, so a cross-namespace predicate evaluated in
tcf_mirred_to_dev() cannot see the crossing.  A same-netns mirrored copy
of an IPsec-decapsulated packet is therefore delivered without its
secpath and is subject to input IPsec policy checks as a fresh receive
packet.  An ingress to ingress reinjection is left unchanged: it keeps
valid same-netns input metadata, hands the skb to netif_receive_skb()
which can defer it to the RPS backlog when the target device has rps_cpus
configured (an init-userns capability setup), and for a redirect can pass
the original skb with dont_clone and return TC_ACT_CONSUMED.  That
deferred path is tracked as a follow-up.

Conditions to recreate:
- CONFIG_XFRM=y, CONFIG_INET6_IPCOMP=y (IPv6 IPComp fallback tunnels),
  KASAN=y.
- unshare(CLONE_NEWUSER|CLONE_NEWNET) as an unprivileged user, then create
  user-owned netns A and B: a veth pair, a dummy device m0 in A, and a
  wildcard AF_PACKET socket in B.
- In A, install an IPv6 IPComp state plus an XFRM forward policy, and a
  clsact egress matchall on out0 with egress-mirror actions to pressure
  veths and a last TCA_INGRESS_MIRROR action to m0.
- Send IPv6 IPComp traffic through out0 so the decapsulated skb carries an
  XFRM secpath, then move m0 from A to B while a mirrored clone is still in
  the backlog.  Release the retained clone after A is torn down.
- Unfixed: "BUG: KASAN: slab-use-after-free in net_generic" from
  xfrm6_tunnel_destroy, with the per-net storage freed by net_passive_dec /
  cleanup_net.  Fixed: no report.

Fixes: 52f671db1882 ("net/sched: act_mirred: use the backlog for mirred ingress")
Reported-by: 신승민 <guncraft2000@naver.com>
Cc: stable@vger.kernel.org
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---

Notes:
    Report is private; no public Closes:/Link: exists.

 include/net/xfrm.h             | 20 ++++++++++++++++++++
 net/sched/act_mirred.c         |  9 ++++++++-
 net/xfrm/xfrm_interface_core.c |  2 +-
 3 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1cb..b5b30b30d571 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1206,6 +1206,26 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }
 
+static inline bool secpath_reset_release(struct sk_buff *skb)
+{
+	bool released = true;
+
+#ifdef CONFIG_XFRM
+	/*
+	 * Split a shared chunk first so deleting the secpath drops this
+	 * skb's xfrm_state references instead of leaving them in the chunk.
+	 * The guard keeps secpath_set() in its "reuse existing" branch, so
+	 * it cannot start a fresh secpath.  On split allocation failure the
+	 * active bit is still cleared and the references stay in the chunk.
+	 */
+	if (secpath_exists(skb) &&
+	    (skb->active_extensions & ~(1 << SKB_EXT_SEC_PATH)))
+		released = !!secpath_set(skb);
+#endif
+	secpath_reset(skb);
+	return released;
+}
+
 static inline bool
 secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
 {
diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c31e..d7e2de02032d 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -20,6 +20,7 @@
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/dst.h>
+#include <net/xfrm.h>
 #include <net/pkt_sched.h>
 #include <net/pkt_cls.h>
 #include <linux/tc_act/tc_mirred.h>
@@ -299,8 +300,14 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 
 	/* All mirred/redirected skbs should clear previous ct info */
 	nf_reset_ct(skb_to_send);
-	if (want_ingress && !at_ingress) /* drop dst for egress -> ingress */
+	if (want_ingress && !at_ingress) {
+		/* drop dst and secpath for egress -> ingress */
 		skb_dst_drop(skb_to_send);
+		if (!secpath_reset_release(skb_to_send)) {
+			kfree_skb_reason(skb_to_send, SKB_DROP_REASON_NOMEM);
+			goto err_cant_do;
+		}
+	}
 
 	expects_nh = want_ingress || !m_mac_header_xmit;
 	at_nh = skb->data == skb_network_header(skb);
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..f99613dd2210 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -304,7 +304,7 @@ static void xfrmi_scrub_packet(struct sk_buff *skb, bool xnet)
 		return;
 
 	ipvs_reset(skb);
-	secpath_reset(skb);
+	secpath_reset_release(skb);
 	skb_orphan(skb);
 	skb->mark = 0;
 }
-- 
2.34.1

