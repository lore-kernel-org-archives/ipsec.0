Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703256;
	b=qr9k+Z5kVlH0ElH/GzgNs4BlErIWm5fpSdH872N07EpLwUy6mfnajcTsS3Kf2kixEEVg
	 Rc8Ors6q28GiWllHfxVrmIKV7LJ3O/57Inzz5nPq/GayCeTx4OVUjylSTJ0VnfpwVxhJa
	 V3fPMMVv9mlvObb7zst9BpDR0XNGTwy2G1BPqYBa5z2bro5tCX/fFcBxqiHmC7obLThxd
	 euMki2aPqvWwjN+5QEvfsm8fcMVnKGh+iigWDqKBmrEYoTS3XIyu4rGzPf/Y015MqkTRa
	 1ogWN0L9u6J6cbDE4IJFxUgH8RwV5I3lwE5yWWUgs+Ys6OEX7k2OnQvD7PSQARUy5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
	b=IdvQ6RyJXmbeNWiuWaWVQYt71RjM8CB+SWHo6ghZPklO139fomFjQZtCwHxtY0Rb8FSF
	 9VD7AIAb+LHrqo7Y8VIMLNQyIzXDp8eBJCvSQ4YzzcmqHGSRGxVyNOhFBRDalMO7rOwtS
	 KPJN5AvRH6y+yh5FXi6FubFsFDmz2rypYQpYIkEJGz+gKVmxsSdPZ3zcYJJTpjsPo8Kos
	 g847nP4ar2PzDNQdP/DC7Z5rPsBHruCZd93yKjYcKhJ8Z81pGJuX+njiJApbbveAd0ZGv
	 xPqpvSgb2FuLmsIR0yXLPgUZHF/ZD4Nlv94e4wuu/Vtb/GC8t4fQWBNDe/7KK9/1yxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hh+KkjOi;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DED7606A684
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 07:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DED7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hh+KkjOi
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3702263a91.3
        for <ipsec@lists.linux.dev>; Wed, 30 Dec 2026 23:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703255; x=1799308055; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
        b=Hh+KkjOiIgM4B8QjMCKDnEXgWo+5j7A9yj9KIOjjSMTlXaHgPU/llCmEIhAkBG4oit
         3EzVwpXYxm9BhU+CAY7b+Qs8lAZkImgKikPAZ4PHycuifU6c9dv/qYu7Zx3XHrUIS3U8
         geH/blMUh9ZDhBIWRRoqf/TtKaho4yPyotLcoflu+VxJL4SYuT5K3IFxRVAuLxhPJIPS
         tOGzEx94XfDrNAEpNOAoNFVAmaa9RkSA9bsmTTku0rZkCMGrA0H1RlR8G6TiS7ivdJfT
         DwSKVfzZFYIF+LpqSjNTd9aNe+ozRvPyaxndStI80GMEA1edavaQOwyk9Eh1RDk2dSVB
         3clw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703255; x=1799308055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs2JG+mJqwGh0Z92Ij2cnoLX60Pra3czB1CrYKhtGiw=;
        b=QZ5kJUd1SEJ5kvzaSkfoOwbMuQ7+TNWRufkCPqo1dmUAZuc2D4VIG9SWtxw0KCC0Xl
         MHH1YaAJu7p6yS/VM0htNfwmCl0np6g8NDGicVXhASK2XoB9EtFHooe6BlQkYszZx1ux
         bAXmvyebe0ZOdqAc1NS1h1kCY+muPT9X0Of7JFb0uHuGOKF+W6VDRNQ7MXg1LWMtKM5j
         tw4Tb56X39Q/esO78UFoLDs8L35s3GwR5KA2htRE+6p2qDSgrjQd3YDB4mrawwc4g6zG
         7x+L+UBmE8oie221ZKmeGH8wZNKY+ryLI9MNXwe6UY5VwH5bGgmBEXxnwMZiKSMLm5yu
         g+VA==
X-Forwarded-Encrypted: i=1; AL+hErHOTe7dk0HJ5BL9OrVVkcXxcwviVej4AkwZiInmJ4lIZI9msOGwUA+PM/Xze4CtAPHwYpNXtw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEE2viw5tDdhKA2gfPd+sEBDBwmvy0hzTDvUl/wDwgxDAlAxDTi
	33kWiBSAJ57LoUtBwXlrd2KkCUvqGEXaHCvmE7YWbcIIXZGBl4eLIL4=
X-Gm-Gg: AZFdTZcD0uAV4MNvF553TG1F2mJezJGuPqJCTCz4AaT1vWnrS4XmFguencC2T7Hdrm0
	r2/C5bSV5gtNtMzKtQyYKYOdViAFkreZKV1qyB5CHKrNkEOWn6WoTTnaLf7XNbtsry61XZOVqMs
	I+JsJctek37zs7Of+vNTiyy9O5/p+alkiFngwTj/21A2eiS/5IEt8nZDjBKB5f9zi2JfVchI8GN
	ruZUkK9C7tyengz6wkBfvPwctUJEXBzd4LtESSX0Ny3d8aXniO6SDzRjwGjlGICH8l2XKbq46AT
	Vk422lmqN0TbY7XRm/zZ5qJ+09imQto0Ya3lx0maebp524TyBAcHAIQdLufGR+m6EMejm9Q2b5X
	Ye0vjhG8Q4V8mxa49tfCOgYVo9oX5xi6JxViIEW3wmdte63SRjod8wL2FBoo32tJyr88XEDpnDa
	fD6sM5BudmDVFe9IB4eiBeEVVb8Km7SAaJ19umPs3wKYLEF559QWnRYItQeAuZfOmstklEyH0vq
	2XVVccsGAoypxA+TKnAVUCW9WQw1tf+6U/EqLG/AU9ter2a7f7adtXzO2M/UCJWlxKxHZQoaI7h
	m9Y+GEW62zSFcqmDzZcfmkh1xnJCWaKoIDEKr1OZL/5HXEGEPyFnd3J38NzWl4AOWgqNzTomCjx
	62fnrzeUwKcAJ
X-Received: by 2002:a17:90b:1c08:b0:3b9:70bb:e858 with SMTP id 98e67ed59e1d1-3bbbb7bdd27mr18966195a91.33.1798703255285;
        Wed, 30 Dec 2026 23:47:35 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm21253389a91.2.2026.12.30.23.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:34 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec v2 1/2] xfrm: reject nested ESP headers in ESP GSO
Date: Thu, 31 Dec 2026 16:47:25 +0900
Message-ID: <20261231074726.2740709-1-malhyuk97@gmail.com>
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
Content-Transfer-Encoding: 8bit

The transport and BEET mode handlers pass the packet to the GSO handler of
the inner protocol. If that protocol is ESP again, esp4_gso_segment() calls
itself and handles the payload with the xfrm_offload and the state of the
outer header. A packet whose payload is a row of ESP headers with the right
SPI recurses once per header until the stack overflows:

  BUG: IRQ stack guard page was hit at ffffb019400f4ff8 (stack is ffffb019400f5000..ffffb019400f9000)
  CPU: 1 UID: 1000 PID: 63 Comm: exploit Not tainted 7.4.0 #1 PREEMPT(lazy)
  RIP: 0010:esp4_gso_segment+0xa/0x550
  Kernel panic - not syncing: Fatal exception in interrupt

One nested header is enough for a crash in BEET mode. If the inner packet
has IP options, xo->proto is IPPROTO_BEETPH and stays that for the nested
header, so xfrm4_beet_gso_segment() takes payload bytes for a struct
ip_beet_phdr and pulls up to 2048 bytes:

  kernel BUG at include/linux/skbuff.h:2849!
  RIP: 0010:esp4_gso_segment+0x79c/0x7c0

An unprivileged user can trigger both from a new user and network namespace
by sending such a packet with a packet socket (PACKET_VNET_HDR) towards a
BEET mode SA. My reproducer also routes it through an SRv6 encap and decap
first, because otherwise qdisc_pkt_len_segs_init() drops it.

There is one xfrm_offload per packet, so a second ESP header can't be
segmented correctly at any depth. Remember that an ESP handler has run and
reject the next one.

Found with an LLM-assisted code audit. The single header case was pointed
out by the Sashiko review of v1.

Fixes: 7862b4058b9f ("esp: Add gso handlers for esp4 and esp6")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: reject any nested ESP header instead of limiting the depth, new patch 2
v1: https://lore.kernel.org/netdev/20261225080419.201388-1-malhyuk97@gmail.com/

Tested on f69035c81d74 with both patches. The row of headers, the single
nested header and the extension header from patch 2 no longer crash. An 8 MB
TCP transfer arrives intact in transport, tunnel and BEET mode with IPv4 and
IPv6 inside and outside. For BEET mode this needs "xfrm: set the inner
transport header in BEET mode" from Julius Bairaktaris, without it mainline
drops the packets before they get here. I only tested the malicious packets
on the IPv4 side, esp6 has the same code.

The reproducer is available privately.

--- a/include/net/gso.h
+++ b/include/net/gso.h
@@ -21,7 +21,9 @@ struct skb_gso_cb {
 	__wsum	csum;
 	__u16	csum_start;
 	/* Number of IPv4/IPv6/NSH GSO handler entries for this packet. */
-	u8	recursion_counter;
+	u8	recursion_counter:7;
+	/* Set once an ESP handler has run for this packet. */
+	u8	esp_handled:1;
 	/* Max MSS segs per output skb, 0 = no limit */
 	u8	max_segs;
 };
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -121,6 +121,7 @@ struct sk_buff *__skb_gso_segment(struct
 	SKB_GSO_CB(skb)->mac_offset = skb_headroom(skb);
 	SKB_GSO_CB(skb)->encap_level = 0;
 	SKB_GSO_CB(skb)->recursion_counter = 0;
+	SKB_GSO_CB(skb)->esp_handled = 0;
 	SKB_GSO_CB(skb)->max_segs = min(max_segs, U8_MAX);
 
 	skb_reset_mac_header(skb);
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -220,6 +220,13 @@ static struct sk_buff *esp4_gso_segment(
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* There is only one xfrm_offload, an ESP header in the payload is
+	 * not ours.
+	 */
+	if (unlikely(SKB_GSO_CB(skb)->esp_handled))
+		return ERR_PTR(-EINVAL);
+	SKB_GSO_CB(skb)->esp_handled = 1;
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -260,6 +260,13 @@ static struct sk_buff *esp6_gso_segment(
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* There is only one xfrm_offload, an ESP header in the payload is
+	 * not ours.
+	 */
+	if (unlikely(SKB_GSO_CB(skb)->esp_handled))
+		return ERR_PTR(-EINVAL);
+	SKB_GSO_CB(skb)->esp_handled = 1;
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
