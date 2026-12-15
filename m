Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342185;
	b=hi+ePnZBxSI+0voRVKSpL7fnz8N9FNSsCXOtECqEHvF0pRNwmwfim4i4HMszsycAAbZs
	 ffzxdHFCRWLRHBJjyEwVRqHnUY0EjuM2WWgAxe4WDmrcc72+rszwZQQ2hYHTVCfxaRxNA
	 qL3Shmz9epPwaJzmtLfYEpePvjOGqtJf/HGUYBqfTcx4mD9URv5sAjMKArrG/M6iPnvPw
	 1SBMltRxzC/ZuexVSCE5UbszWu8+qHvDuOYOrobRHZznrb8bTnv3ckhLoU+cO1azV845x
	 DhNbDaDs75yi8jZUY17DsGkabbJAYioJXqLhg/l+Rj56zScdKG6f2aXQHEugIFTKQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
	b=jQPsu6szeEqWYGDgmO9rEjL6qwkagQfWMzwioHS7E1m3JM0ZXspvZJQ4UhYdvCqWordQ
	 A+9bdzdXxYeEC7BGWhydW/53rxyal4Ze/5G/alkOYhX3T6owLbp0ecP/GWP5RePLWa6Y8
	 z4OKWU16nkx1zYnDxSETS7b7uv1+uudhSpJDxH20y0rIJ+P9BcShtosRG1iCpu6UoRbfY
	 E4hgWXE565e4bZ7wWsga6TyQIX/wXH4uuOKxF6AHarlfiPIxHz7XSiTvQRL2yLgSTVlNN
	 SbmBVQRwY+v9DuQyhTrgUIUJWVWQe9fHzCSAww4ss5YgEMieDJsdVG6UQWUA9P53uiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=AxIuNjD1;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B263D606A327
	for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B263D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=AxIuNjD1
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso440906a12.0
        for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342184; x=1797946984; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=AxIuNjD1eh0LueseZtnjQLPgP3AOBNlPgZsQfDm3kZnuZI9XUv72fclq7qyhXQI+eA
         NdLcWDSc/yT/xHzFLLjQKWgA3kTeeUCXQt5G2zR+9xcMQplom3nUgPE4e4IV+rLG45N/
         1puoY5SklELC7CHEFpapNhGnguwklBZYhXsuCRuaTzm3E6KupN84C+UYX+meKX8m65RQ
         BzWHHjFpFbrb2ixK9xnHkjf8/duSM7NSQKpD/XImE14DWzArj09I7sm3VPE4/BgA8svC
         I+59Cw7xqblFQ538RXJnovoK12Tv14e80aN9k1MQkLTzKKTeIghDKb+iE/Dd2LCudS3S
         dTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342184; x=1797946984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=mJcp4jRNfMhAtlqeM2jVFbBp1AVyJ6k1459m77aMPEGJtT2mHo2R+/C6/FuQpVXNd9
         TXpkc9mtErPxQ2wclB7ggW6kWx+d7NJKYdeCriJavoWqhk11ruYST6dbq8E1rrc5siBp
         lkB+8Dr9mo68lMs8+oLhHf1g0Nv3StvWek4LLr21Yxu3h+LjfK5vtkhnjb3Q6dz0HuDH
         V6LWp2b3wFJ5PyIm6WTDSBq8g6HJ4diYMMSBW0QRukH1JsbmJ1nlX0enOBlIIwPP9I40
         abQgA6VH5bj1Mxr5RV8EKCa0YC4Vxo6cGRS605gG5IJKs9G9G/p1P4EkY4N26+4vhvhO
         7IKA==
X-Forwarded-Encrypted: i=1; AL+hErHpxv33BSPX+xgjkm/0MyZPxi3U7xBQ5umfhymAKnozpjEBr5S/IbnrcXIgkANpXJ7OKm6R4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNhEAZrNAa/ZAeHzJkVZ+h7nHAhvym+6Idv3jEoocwYZCnlY3b
	5/EX1y5O2TFoBKbE83hbLXz1l/wgy2hXrBmMRxbcSwGjMgwt847xk9FRRoZ0yZUjha8=
X-Gm-Gg: AZFdTZeaXN9O6YFs/GZAUr5A5e5lxJaZBLnjIsWgs2mevT1QLHy8IYZLo10ZQqBBGde
	hL3dIdN0gWHtGyTEWuY97rYEpRU0uX9zvactyidPY4FNK9GSR+uZ50AafZGhNAOlVGYfAdOx9j5
	Vz0BIZgyTWOyeS5daInOR7qh0hp4eXZDO7Y70tvu+/xNfyLVxdO5VDkW7iNOJZwzWJAEPSW/Xtx
	bGGkKxWV9GGWVghMFocXzwJZKi4+Rlj0BjxCIsXxIUfFb2SsUgRqD4iES69rDh7U7ewbDlpkhoL
	Z1ortIkj/lL2iXrKYhcpEvUy5FdyDmPc1yVQCo9z7ZkSDBSquWf4Vfi07OoC1bMbXTc4g3Ql7Gd
	u/bLrlXiaT3ELsLkT4ctJlIs+kVUddgQvV/NxLAXShgM4EPDAn4/vkXzkhDyapQfM7SVz/OcJKY
	3khSC05IW94HxoTs7V+Izybe/SN0wnb5H1Z9pglaMUUTrZ/1vmpPCct/3WSXfeYzOjVm+Ste0pM
	IhDsPAErPiRoDow6gLiiY1LUXwQxM2I0TYvH+xAkbt1xj6hvar3PDe2rordbMpfetDjvnyrTfUX
	qJMw5xxBuJ/89kjfXClbAhJ0MgJOOFcZvpN3TsEBWdjN
X-Received: by 2002:a05:6a21:ed13:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-42341a253f9mr9329704637.46.1797342184067;
        Tue, 15 Dec 2026 05:43:04 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:03 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too big checks
Date: Tue, 15 Dec 2026 20:42:55 +0700
Message-ID: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
such as vxlan passes its own socket as sk, while a frame it forwards has
no skb->sk:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Call xfrm_local_error() only when the frame has its own socket. A
forwarded frame then reaches ip6_fragment(), which sends an ICMPv6 Packet
Too Big. Callers that pass a NULL sk, such as ip6_tunnel, are not
affected.

Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
dropped, and a local sender could get the tunnel endpoint address.

Found by an AI code review agent. Reproduced with KASAN on an unmodified
kernel by forwarding a frame through vxlan over an IPv6 ESP tunnel. With
the fix the reproducer no longer oopses and the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4:
    - take the IPV6_DONTFRAG path only when sk is the frame's own socket. The
      skb_to_full_sk(skb) check in v3 could report the tunnel endpoint address
      to the sender.
    - keep the sk check before xfrm_local_error(). Without it, as in v3, a
      sender through ip6_tunnel could get no error at all.
    - add a selftest for the vxlan case (2/2)
    v3: https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 36727e33dc6a: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it. A too big frame sent
    through ip6ip6 over an IPv6 ESP tunnel gets the same ICMPv6 Packet Too Big
    with and without the patch.
    
    Not touched here:
    - xfrm6_local_error() reports the outer destination when the inner checksum
      was done in software, for example for a UDP sender with MSG_MORE through
      vxlan; the same without the patch.
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..0c1359155599 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

