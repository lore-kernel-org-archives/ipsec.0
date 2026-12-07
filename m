Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653039;
	b=p/b5xmbvdCFx1Epo/FMbFk/jw0mFzsmzY1+r22Q2I7LZUi7/1A9xVtlIF+O8MF/qhTI0
	 vH013iMm9lgkSYQJwm3YQCWtwaBsfZKxQDNTufuupKhEZIBu23lBHP1IpyvSTo8SYJ8WX
	 GcLNN2t0PrpS7sq8Djz0hl9BLoOlxgdq3Yx5VvWaewIVb+L7UGQDKEQI0tpfWhhrlsDf+
	 N7yadZXz68l4P6S8qKGH/eRAMV0gKqSEomPNtS5msax5b6WBOAAYij4329z/WnXzGNwPN
	 Lrja2R38tMMOGtfFQsh1jDjlo6y5pae2c/skOK8oQlJM7p8vfIMWPGMCbRvYb3SjFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
	b=BxUhq2mOVsgd5c6XaxKHnTtuFY8hFqfpZ9GjzGqgDQ7nNHxpoXhtnFlg0mvKj7kVOimc
	 4RuRz9tL2N9PzYoebjqZpfRgKYblrYbeaijd2AxTq/iYWCv6p6SVTx39BTKP6A1Y7anDr
	 xZBfuDspZeReBpxDAb8yTziOR6YllKy1Jd5+zjRKUAoF/BCCnHCwgoD8KRs+n3wzhgEiV
	 dkNLhAyVlP896cKqKvJ0kmJPR5/ZN3/huV2QoA5B1C58+O4ekYWUS31sZBdhbc2EyqLFp
	 5m1Hudawy13z1llPZVVKoXqzL7vKwDEMANuXbkqiGx5fIgENLkEUgRdWCHrmvVEXuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ldlA3LrJ;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D11606A330
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D11606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ldlA3LrJ
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1216232a12.3
        for <ipsec@lists.linux.dev>; Mon, 07 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653037; x=1797257837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=ldlA3LrJiWGdfscRdn0HoowhhBhRZmgmTLopL72FKMItkrtxQARv9kIvt6tJDXSkJE
         K4+3a3EAluU5nh2eX3td90/p7MN9nrefxogEyFCxU8NcESn/5JkECzlEtzxh+69ThTjI
         XeqB67Mpl7ALLuPoucThG5sb0vWvp8eJxXYvYRRBcLp7dctNNctwONZcDRlbUtKl64Do
         Jo6HBhxYKb/vlwDKCaOQQmY50lkrdDe2qtnyRS7I6dLehXvEnNx+EHRT8Q6/zsQ7/3kf
         hDX8KwzuXltR01rA9Lc7cCTGAFN0z8AQkmguFHI6HjDSSh5jzxRE9UKAAh1bXb4SPbYi
         hkIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653037; x=1797257837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziPYML1Ysxyw+PnMxM3z3MVoiuUX/vcPz096bWt1Ydg=;
        b=yEMM4HGHPDnPyu9pEEyc/4BESWuJGrWRZIF879Q5LkVPmY2r8khRppp3yqU4qdH1q4
         +zN2+LulgFdYdDalCvDUtk1j+imdOfxNz7KL5QKCI5Wz/RARGDVCkxZuvZNRN1ygWo8Z
         /nBbr7Tkd2CjHG6+gzrgJHKoi3Qef2ijH8xAOLHfm2DNdCGjz944HLFxKuKRDdtBAcG/
         o3OVk9ElU75sHBHeG92feLaNMytIIN+DDyUl2Gn1+b5T7JZEhXFxvmtXP/ekeg2XobGd
         +4bGSUDFDwv3CDXrxxTT31IlQHjj4nXXlOYstmyxEJgld+xMAmH56o23mTlHd0FUYlFH
         NBEQ==
X-Forwarded-Encrypted: i=1; AL+hErFt/QYWY24RRLkVWUKny9Bqa7G/iu/U+IqK6Y1EhbCnkgB3o1HIQKPDeHkVyIHf2z4uxDK9MQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2b0f0gEQT55axo8OxZ06Ykvcszz6ynELIlYC/kSVOjJfdn/rn
	CV1ELeep+tQ8LiRSnCK+6lNPTFyI9q93Y/K/SePpsEBTFyiljvxASJv7LFxVe9J5tM0=
X-Gm-Gg: AZFdTZeey1w1+tjKDE1b++WLrCCiKnA2pE7+mrMWEEwdVzBXfci1yPfxyVutm0yncfS
	glijvT8DJUVb2QINnT2m7Y/18cmIR78Md2cCjN86MlUqvS8SyNUpJi9lfMP7JHOTK07AvqyFd75
	v5bYY4tCCSgu0ckCdON6Uth5NyzuRGYDSICpeHm2dLA5M/B13krY+s6CdmGF3kJv1NIgEPs/TfU
	0mlBdCOBdcOJsU9IaHV5GlIWERClU1oat4ylql5lIu541pk69kW6X0xMw4Jxzw0QqY66UH4hbEJ
	MFRwYg8GUTFmCS1cNBaQZ26Y6lomJX5vjk00qTT668ohOfVi2g1ufEEc71bq0vfe/KOznKj7SPh
	fSYAeL36no6H6wBNKhlR5jn09/qCtQUHQEINpdJHzV33F2HjujoJbC9vpeTxlJr/wheHbFtTUZg
	Yp+yIKjz5g0tN+uWFZsTYU1fjD+QUV+iWYrQPU08QHEgAj7TQ+wz2gnWf7d6w2m2+EIeWyxj3VQ
	KB5hM1Bsf73AKdhhJ1MX3DykY0WGf2s0pijEFaO4bVcnuslb425bOZtWMmses1EonUoyDp2gFTC
	bjkyo5YNXu64Qk4pMO4ACqzXz6KUZwet3nN80PC1cunfaXdv5+HEXrHQgDSg
X-Received: by 2002:a17:90b:5607:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b5e064cb69mr9849513a91.38.1796653036635;
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
Received: from rmustafin-laptop ([118.69.61.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22889307a91.6.2026.12.07.06.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:16 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v3] xfrm: use the frame's own socket in the too big checks
Date: Mon,  7 Dec 2026 21:17:07 +0700
Message-ID: <20261207141707.927138-1-rmustafin@cloudlinux.com>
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

__xfrm6_output() decides how to report a too big frame by looking at
its sk argument, but xfrm_local_error() reports to skb->sk and
dereferences it unchecked.  The two differ for a UDP tunnel: vxlan,
geneve and other udp_tunnel6_xmit_skb() users pass the tunnel socket as
sk, while a frame they forward has no skb->sk.  When such a frame takes
an IPv6 tunnel mode xfrm bundle and exceeds its MTU, xfrm_local_error()
oopses:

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

Commit 1620c88887b1 ("xfrm: Fix the usage of skb->sk") changed both the
IPV6_DONTFRAG test and the local error test from skb->sk to sk.  Test
skb_to_full_sk(skb) in both, as xfrm6_tunnel_check_size() does.

A frame without a socket then goes to ip6_fragment(), which sends an
ICMPv6 Packet Too Big, also when the tunnel socket sets IPV6_DONTFRAG,
where it was dropped silently.  For callers that pass a NULL sk, such as
ip6_tunnel, the error goes to skb->sk again, as before 1620c88887b1, and
a request or timewait socket that vrf passes as sk is no longer read as
a full socket.

Found by an AI code review agent. Reproduced on an unmodified kernel
under KASAN with a frame forwarded through vxlan over an IPv6 ESP
tunnel, and verified in virtme-ng; the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 7e1392a42ea2: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it.  Through ip6ip6 over
    the same ESP tunnel, a too big frame is dropped as before; ping now gets
    EMSGSIZE on its error queue instead of a Packet Too Big.
    
    Not touched here:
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
index 44b221a09a0c..d38311645908 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && xfrm6_local_dontfrag(skb_to_full_sk(skb))) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

