Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917654;
	b=zYC6gqqTHt9fQ/1w5GYGQQ278rmNr5ahRPpFUz6xq00Y2cw8wY4WnbC9Y47Hnw0ZQydh
	 ckT/R95rtvxvbpUGfIcuvUi1i1Kj2l4LA1P7p96ZPQsErHJ/GPQqDrY94twLt+Jbi4+G8
	 KeShHCUzWptZ+2GaVGi58aGC04eME5XkHoXnSucTF+4whkiOsxozuO9Up2s1RIOK26pHx
	 FmS/hVKvZc/ieQb/5njVGUWSyVR510Kcu0EJZE4vIrXdDDks/is9YY3ayJpqSNEo/Yy7H
	 YpoM12Q2tGul2tjeTciDDCOVT4xL5Nd9zb+ZkZBwVkYk33eNLe6LiZDc5t2nDB5Th+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
	b=ldKj9uQ8PXabY5Qjl3ZdxK102JQtsJdnnd7aQO7WuDixeNZHS8du38FYgQu2uWRAoGvg
	 MYncO4/ChfQSQbezHMjIz7jeo4TwwKsEC1DJfCKXzlIlr566otozOrv+69qLYmscXJLQ7
	 NxW4CMX90RjJgr4i6Hkww3i1ErNfmXMexgDE8YR+Nyk/8E8MIljqxyOGnu0SK2d8Rd4bA
	 nm2Z06kySr4I4Ql0v+3aYnmrMkE1z+BtSaJsQyJQGw5ft6Lt8BdtuJ4P3Xmietx79/NDV
	 X+W42LCS4EgevnPkuBy1BBWm+0d5N+JLxMkPo8zUdOoMrpVhWJ5razPur7uBZYDOZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WWXsLnfA;
	arc=none smtp.remote-ip=209.85.222.228
Received: from mail-qk1-f228.google.com (mail-qk1-f228.google.com [209.85.222.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43A7606A329
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 02:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43A7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=WWXsLnfA
Received: by mail-qk1-f228.google.com with SMTP id af79cd13be357-94961b68685so756047285a.3
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 18:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795917653; x=1796522453; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=WWXsLnfAVVGL1+Z2KSnrU1Aa+3uw7dpNvKVAJgzafRUs8Z0bOYmA72oQwMwmoBVu5v
         u957wHcNGyaSNHeO0Gn18KY6IGyRsHojTpUv/ksEO4DzSCG5whtEWOuNXS1uVwnxfYXH
         +U/f9qJukc/o+kf/jZoRxbckOkXFx6cbqhG51j+Cm9rkhn5w2C4CN/TaGP7dM/lL1F3f
         1jqYP9yFsGpFHZh9jbI+G4KbCTcAE1aq1fCCq2a9IZlPVafBgnlqYT0pfYSGFAt6ZEGQ
         KnqaX6HdAWzgzNj0B92brSCmWCDMjdKVyleLwaWNFAg7si28d2pFXcbnnXhYuPZCVmzJ
         771g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795917653; x=1796522453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kr4+CIp0OyMS3P43z0dXIPJU2QAiHr5wTzugTPF8gCI=;
        b=GjkS8qExrpLatoKMPFuQLYjxkzx05as1Lva8d5e7TDgLN39fE/i7aNlZ2Om8obozmq
         S0NrDCqPFamju4NVxZuHTHl+Btq5Qd55gaA5KKzuZya5HTpkCS0PLDltgSguDAEYcS9a
         NJgA4gnqqQDRwS0L1rpcODx4V/c9T0YU0C7gqV50twlqC+X2ZAPfcfE+/p0Wd+JuvRqb
         XPuVLmL9Mp7Rjet9DAmzl0UOpGNpBU2CAXPfPUfuyeANYNbRWwbFbKDARcqbhZXCcNJm
         CpqslcPytflwZO0w+VIoCnlebt3HhKM3eDWk6iJOaQaiXpWnAGOB6KXtqChaKOXwijEG
         LL7w==
X-Forwarded-Encrypted: i=1; AL+hErGy3Y1RZnEiZKAd3hkefCMIbtyY2jFLlaieo23J6VuKT6mLWJViE0z+29iHN0MOGpNAWo4Oog==@lists.linux.dev
X-Gm-Message-State: APuU4Z85AOaixuRuEHiDpFRh4Ab4/Deba961gFrVCz+yptM5uXTSHF7R
	hjAmPz4Z6S/RQT804QYk6rRl0O6Kq5jwpSbk3pSL1gX/aYkmsInwiBHOaRfk8KNe5x5yzFoAr2N
	J8u1pptXnbu/1xEyhkV6uGCG3BZi8ONgx2BUc/6MX3HHNP68y1QbH
X-Gm-Gg: AZFdTZcSdAPOj3m8/F57lPklSpclWMBhAPz9BakLieB+tXv5vewi/CxvCO1UF/jEp8I
	LwB4Xa6ChwOimvjo3l+tW2/2OYHuuwyp6++UgCbsiMEXxsHjhVY59r7ikB9kyweocI6oGTP7LLm
	TI1VpPM491TeWCU2FZiBc8zVed9354Il2zEw7l2PIRKYxrf70j0ydtCnNI8rtZDLDZKx9DnWobH
	Tcgpp6dnPrQIc/iqUxFujmeU4F3wYqKfStkXR7tuA7CW+A+99dnJpS+SIWVuiPU2EnXkOF+8qdH
	mszsUGfsY+pLWOdPRj4OVeagP8MU8Sb3nJ5QOTDa9vlTqMoDVLZNFqy8SHWxnKKq94FAZFZrH4P
	cy5KHcFuVAqFovZzHuyJB8lC8HWc=
X-Received: by 2002:a05:620a:2728:b0:93e:fc4e:c490 with SMTP id af79cd13be357-949ba9c721emr5335840485a.15.1795917652572;
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3de1c9sm246959985a.17.2026.11.28.18.00.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 18:00:52 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
Date: Sat, 28 Nov 2026 19:00:43 -0700
Message-ID: <18d5643f-80ac-426d-9c41-9c23de7ef087@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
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

iptfs_skb_add_frags() gives an inner packet references to page fragments
of the outer packet and adds their length to its len and data_len, but
not to its truesize. Socket receive queues and IP fragment queues then
take these packets at a fraction of the memory they pin, and reassembling
inner IP fragments trips the truesize check in skb_try_coalesce(). Any
host whose large packets cross the tunnel can trigger it, on a receiver
whose NIC driver builds skbs with page fragments:

  WARNING: net/core/skbuff.c:6355 at skb_try_coalesce+0x4bd/0x4d0
   inet_frag_reasm_finish+0x12e/0x2e0
   ipv6_frag_rcv+0x9b1/0xda0

With panic_on_warn that brings the receiver down. Charge each shared
fragment the bytes it references, as skb_segment() does for the
fragments it shares; their real truesize is not known here.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 5f2b6a909574 ("xfrm: iptfs: add skb-fragment sharing code")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Tested in KVM guests with 2/2 on ipsec master: without this patch it
trips the warning and finds a socket charged 1.9 MB for 2.9 MB of
queued datagrams; with it and panic_on_warn=1 it passes, two boots
each way, with lockdep, KASAN and UBSAN clean and xfrm_policy.sh /
xfrm_state.sh passing. Under KCSAN-strict it reports nothing beyond
the unpatched baseline (tick_nohz boot noise; nothing in xfrm). The
proposed IP-TFS KUnit tests cover this too (iptfs_add_frags_test and
two more).

Found by an AI code review agent. Validated with the 2/2 selftest on
ipsec master, no kernel change or fault injection. Tested against
that selftest.

 net/xfrm/xfrm_iptfs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 0313a43aa8a97..0b9642208c71f 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -460,6 +460,12 @@ static bool iptfs_skb_can_add_frags(const struct sk_buff *skb,
  * that the destination @skb is compatible with the walk and has space in the
  * array for the to be added frag references.
  *
+ * The truesize of the source fragments is not known here, so @skb is charged
+ * for the bytes it references, as skb_segment() does for the fragments it
+ * shares. The source keeps its truesize: from here on it never enters
+ * socket, fragment or qdisc memory accounting, so the bytes are charged
+ * once.
+ *
  * Return: The number of bytes not added to @skb b/c we reached the end of the
  * walk before adding all of @len.
  */
@@ -495,12 +499,14 @@ static int iptfs_skb_add_frags(struct sk_buff *skb,
 			tofrag->len = len;
 			skb->len += len;
 			skb->data_len += len;
+			skb->truesize += len;
 			return 0;
 		}
 		/* advance to next source fragment */
 		len -= fraglen;			/* careful, use dst bv_len */
 		skb->len += fraglen;		/* careful, "   "    "     */
 		skb->data_len += fraglen;	/* careful, "   "    "     */
+		skb->truesize += fraglen;	/* careful, "   "    "     */
 		walk->past += frag->len;	/* careful, use src bv_len */
 		walk->fragi++;
 	}
-- 
2.53.0

