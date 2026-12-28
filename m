Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467810;
	b=GCv08I+vlr3ZhLRv/MhXThjw7c1/pblFT9K5Wz2Zr9U/YS+ceNfPm0SOjLk0aIEpCOgX
	 +Ngro9/hXO68xemSi+43Fy7Oxf1BfW7HnP3hRVOPdVKs/NxUklGcXUztjzveDkBn/hvhc
	 3s08R7QMuGuTTie20hrOve9FZdFCCq8QmrS4mj4UZ4NFMFBIInR0d5DkteLglROm4KcOj
	 J2PBoNlhmlbdVDPsNIKTbK6zbw0pYKYOHhdC8FrK1/c2SjS9PwrMVECp0ViQvDuwRePih
	 edTRi9jzkkAQTI1etThE9KO63dVjn/9umS/sWG8AHYtQxD2EJ9c81kmFgdlJA+x7Emw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
	b=cwBdtyO1F427oz9rqZHC8mSIP3xO15yUZY8FTG/ViirqSvsNl8/bqTdooTISKxw4kqnF
	 /WhOt13GKcgiu76fdusL8FHN0zw4iJsdsNhimiH1tl+nZ/kEyHzflk0bRZFKZMp9n8Csh
	 EnjBkdXMKpyfNTMA8ORwx55nK8aTadgRhTL9cZ1DVKUYXp3ZDDGtsPj4CUFDb/Pm7Ip0s
	 42IWBaWOi5i2x7uDxRX2vfym5CykjRDdV/J82focaffpBpGuiF/Q7UNZnGiZBJ6LGAxmu
	 cts82sLpjaZU14fw6EsKkR9x+WJk+6IqXMLC0u1z4TvE+0untABDfylvLI0Gr2/jUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="qIDJ5l/4";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04643606A31F
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04643606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qIDJ5l/4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7445799a12.2
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467808; x=1799072608; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=qIDJ5l/4sGmS7/vyYMRsLzrpApGlOhTHXv56rlhcn5Juxu3cPlgofP0Tp6iRSrIJr2
         gM+4RNQFItRHcoCn3TixnzwGKtwO3YSRhbJXFoUqPbs2Gn4cpXBnR/y8tMQ0lECbxC7R
         OX3yAXH5RYyn/t87EgdY6leL39vExrFtE5C/KaFSkd9wfwJxya1vS+NdFpll7xMOFxGn
         xs6e5sJ1Rx9xVmo8nv2C2TvyWe4G2qrxgzGBthHRvvJ2Wh6ke/mfRhdCpmOmp0jK87+N
         6BNDlCzfgb7j1YbAvUis3fhhEBpTOU4KQX9b3JZIapXr/g7vYvPMMU7Mf6IlDnGq8xKF
         3OiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467808; x=1799072608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=AtOjfJLVK5Bab4VJv2iIac4dqVweoCrBC67y0LJvcraqd+SbP3iL89HLDoAM7v7+O0
         OgS02N5wgjXAn0gNcZQasPw/gu+scXGUQoD9/sLwVhnmyHWTJG9+dOJWEdzyFfgxXrnz
         1MbRXdqn5EE914ANSA2dO3F7TvokZe0RP1Rw+N5pNCAU/iYtnlRWlVn4T5cVDxnZfH9C
         2eK+YgabMEj/vHJTlS+P0jXMFT/iKsk9IvcJxTA+1oqWQTTwFo7iUeELSKfSqlHRusxZ
         N9xoM7M0hWgrVfduW6oxadRla1uHLk0SVzbHUR565z3dyfGvKLFfifrV6HLuJVXJrZAs
         A2Aw==
X-Forwarded-Encrypted: i=1; AL+hErFskrJ5OcPAReDF7LQ/Sz5RI29tGwBsRweItBXO4WCGT9EwQWr5C9bHHExeipsYYSSzJt/Zzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uER8isffxIRWnWkP/YTQNt+pG1PGa/UpFWdNDNOWfipbN83rvk0
	rceq0fwO8/Rth18I0EMVoDsKoV0YRcujXXKFmHKGyuoDvSmJazg7LFMYX4gy3xkVBw==
X-Gm-Gg: AZFdTZdt8aoAsqL32OQBOY5iy2fvxH5OL7WNElyu8sd0aOXP0kM9Gpg2G0KKD7M5vky
	w6nJdoG2pXvoK4ippWkago8MVr7pN92zp/nDNHrGGLSFfPLWOv6xHbo4rWFv6eF9YmlDcAJVgu0
	U7scbsUpQldr91PfhWZbsavLqwaYV0InS5LYOJMOkZAiB/Wj27cTLMAIGv22e+SK8Iy7cT8P3TD
	ilUxM3Gn8LzseKbCf96b1OK8yHRbSSfezvEV4Pdk5eWn9dnsiXIpwurvxYwb1hqiO8MrP7PU/bh
	3CrJecB2zSm9k8Jr5fFgwB9tgbaPUYjtV462SYylyomVS+CIzg5nRLdey5LbOibT30p4iMiQHlj
	xwSTpVlLogvNF28ZyKgRgVhZtV9y54Kd11eV/0CZWzuMu6rqjpFDCVhfeg+4hD5D2H+L9hDpuf4
	JiltR3DbeAcypg/Gsixc4pnbL0MaqZfwbJsweGKHHk7GkWhVZZ/GwItZ8GtkKRjmxm65cDfXMu9
	ghylNSzoLXgnm39V9K4PkaGXNmuxtupg32lOqkT81znQeRepMlGYQ6kwvVKkSGLmy2wtJuVh/8f
	bKjbqJKO7dC5FtEr3vCWz2E45fulAw89lDwY5Tddl5hgQXH15LNS6p1OLYlV6rJn42YK6IsjSf1
	YqUwByLusI8wOGsgJy7eLU0tsjm6GVTJkmsodwCxbwFhWO4rLl0eMkEtJ+GihEzFYXXH+Uu8f95
	ENBxF39pZQWboLIzR7xRYHbduT9vMNI4Qx7iDOykgNmyhmRpQtk/VBB+kyS5ZRQLZLiALweT49m
	yF0E0kn6vaC/EDWO9wDcRw8RWrKVGnFExqxqFaQ4XWomO8LjYVIz0hmkxSOyE/3232udqjJUw4T
	AGs82NVhKpShBreJ/Ga+F5T3jj6FfwAzPPupU5cpR1FbO6a1VXX7zVZ7anLJ7XI=
X-Received: by 2002:a05:6402:3553:b0:6d3:bb8a:16 with SMTP id 4fb4d7f45d1cf-6d3bb8a074dmr8871745a12.19.1798467808205;
        Mon, 28 Dec 2026 06:23:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6971373a12.32.2026.12.28.06.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: make the head private in xfrm_output_one()
Date: Mon, 28 Dec 2026 15:23:25 +0100
Message-ID: <20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de>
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

The mode and type outputs that xfrm_output_one() calls write into the
head of the packet, but xfrm_skb_check_space() expands the head only when
headroom or tailroom is short. Another clone of the packet sees these
writes.

tc mirred can send two clones of a frame into a vrf or xfrm interface
with a transport mode ESP SA. For the first clone xfrm4_transport_output()
moves the IPv4 header to the front by the length of the ESP header and
the IV, 16 bytes with AES-GCM, and the destination address then lies where
the second clone has its version and header length. If that length is
larger than the second packet, skb->len wraps in xfrm4_transport_output()
and the ESP header reaches past the end of the packet, for a frame from a
tap device into skb_shared_info:

  Oops: general protection fault [...]
  RIP: 0010:skb_release_data+0x7f/0x170
  Call Trace:
   sk_skb_reason_drop+0x53/0x150
   xfrm_output_resume+0x254/0x650
   vrf_xmit+0x3b5/0x4d0
   dev_hard_start_xmit+0x5e/0x1c0

Other lengths crash in the AES-GCM code, which gets the wrapped length.
An unprivileged user can do this in a user and network namespace of its
own. With IPv6 the second clone leaves with a destroyed header.

Let xfrm_skb_check_space() expand a cloned head as well. SKB_GSO_ESP goes
into the shared info of the same head: set it behind that call instead of
in xfrm_output().

JongHyuk Kim reported the crash on 6.12.123 for a vrf and an xfrm
interface, found in an LLM-assisted code audit; an AI code review agent
had pointed at the missing check before. I confirmed it in QEMU on an
unmodified ipsec tree as an unprivileged user: a vrf crashes in each of 3
runs, and so does an xfrm interface when nfqueue holds both clones behind
the header check in xfrmi_xmit(). With the fix neither crashes.

Fixes: 1181412c1a67 ("net/ipv4: VTI support new module for ip_vti.")
Cc: stable@vger.kernel.org
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/netdev/20261224125300.1460537-1-malhyuk97@gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Up to its v8 this was patch 1/3 of my net-next series "net: keep the TCP
fixed-ID flags on the header they describe" [1], for a packet socket that
reads overwritten headers. Since then SKB_GSO_ESP is set behind the one
xfrm_skb_check_space() call instead of behind a second one in
xfrm_output(), which expanded the head twice for a device with
needed_tailroom, and the patch has a Fixes: tag (both Sashiko). IPTFS
writes into its packets before this point; commit 3a27b953b4878 ("xfrm:
iptfs: don't modify skbs it doesn't own when aggregating") fixed that.

The Fixes: tag is the first device that gives a cloned frame to a
transform without a copy; ipip, gre, sit and ip6_tunnel checked
skb_cloned() at that time.

The crash runs were done with and without CONFIG_INET_ESP_OFFLOAD, and
with it on ipsec-next 4d12fa4df5c15 as well. With the fix, a second clone
that waits in a netem qdisc leaves unchanged behind vti, vrf and xfrm
interfaces, and xfrm_state.sh passes. My BEET series for ipsec-next
changes the same file and merges with this patch without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-2-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 8a627819578bc..b48cb9238ac9d 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -36,10 +36,11 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
 	if (nhead <= 0) {
-		if (ntail <= 0)
+		if (ntail <= 0 && !skb_header_cloned(skb))
 			return 0;
 		nhead = 0;
-	} else if (ntail < 0)
+	}
+	if (ntail < 0)
 		ntail = 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
@@ -574,6 +575,8 @@ static int xfrm_output_one(struct sk_buff *skb, int err)
 		}
 
 		if (xfrm_offload(skb)) {
+			if (skb_is_gso(skb))
+				skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			x->type_offload->encap(x, skb);
 		} else {
 			/* Inner headers are invalid now. */
@@ -830,8 +833,6 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		if (skb_is_gso(skb)) {
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
-
-			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
 

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.53.0

