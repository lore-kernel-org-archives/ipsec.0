Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729622;
	b=NE68ehGgWnz/aLcDUryl1MUDdhHKf21un9WkFGlE4orHcuNEWWKC6YLzT8yculmJsC9T
	 KC7mb3vXW2tFv+7kuWinTw+fdZ8CE2eTjXZnc8p12lEO3KknJSFCko/5ismNzMFiD1Ir5
	 nzx8xHvoweP1QGDuoG2GB8cHV58W+K+7s6fzDzgZORhsKqnhoMaxvWwA4mpwNIGZkBoZN
	 qSxyJKy2zQn3hUcKhpbo6sRh9igUEpJbLLySFMvfr+wK9aRIWmaTFmuKqIvqw22RIZFmc
	 SPmUrO2LaiDsjvRH49h59n2K3XCQudjslsLDvWUED+wC4BMvlKeMJsfaRzG5GRHtBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
	b=1jZy3mvALiMfubSyT/UUSge+VgBM0MXSL960fr1dfu1mt+OBpv7YkHsQvjeFmRqWWo9B
	 pzFxYgrM/PwvK6QUIfAdBOUrZ/9Q1X0hwss5lREYMNuCaKvOZeODOTdT1ZaTR3Ba915b8
	 QnItLQupyveuw381lbNN9/LTYCl2ko8rmhX52c0q4kTG1NtZeyFTA9DQ8zEvRCkHrGxjH
	 1aCrxlhVjfYspP5KaXOMqUT8/l2eCQtMrI3vR+axwnD9wh/8n6LuEyrxJcmAnU/KOQIWc
	 7igMOADPYOaenbsD7lOFFC/DyDmk+903lbaCDq4wi8BImiioKxylyOCKrGEvk+QRa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dE0nnUNr;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92410606A32F
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92410606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dE0nnUNr
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7869145eec.0
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729621; x=1798334421; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=dE0nnUNrQ0ASCRt/5lmLHEJ7UOTP4dYnSMctEyejHY71xCurV1/XJ6xxf+6uP7EHB4
         kH0aVzK8D2FmF4ZGj0VbpZXo8sjQ0WgsFZiDw7WOFk/pprMCJYe7SHUOc0sWN3yIUpRF
         2bcLcAeJwg4wLvdRwz/NOCAwEb9jKzEliWE97lMT5jAaRD1m263Ihs+7Ow3FXtikp+W5
         15UfR+1bNE4gONKgSCi3CHwsoxxRTipuEhon8z2F8HoWDCIg7RP216rrTxnlqtVtLNYM
         d3tMPLUxUc7zG6OCCtqThrCWTj+keSF2rlkTN/QfH3nhVzDOrTs8bD/U2eZvnMCfm6lr
         YJ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729621; x=1798334421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5NKLbh5/4+rWTsR59ll7fSWo4W1HLlIy6IZXCOnBaw=;
        b=oqTzyVwWKuGL8L6pXyezF7pNYiWrd/17tLQ1UVq0wYErdJOcD9+5rLUTFJljm8qpNA
         pXP2rl8pHfvcsY8KWSB6iyZ8e/wLy8S7WiakwGbYVoBuHoCOVQpQNpPZ1Xo64Xi5ityY
         aEdlAW52SPJ9NjHZ6yZmYgsBPOPSSRz6xcajiVukz4Jr3SoInHtWxeEBr3aYqxllUG69
         gh4VjnmpugxlKqSlG2YCZTVRYMMKYtA1OxCQ+sJEZ/T+Y8md0FGdqSjOi5Jb+4QtOl7K
         7dqTjB/OmdxIYUCSLbms9Vsf0f5dnsRSa0POGeJot2Jl7QMG0PvUv0+IsLaxHxwhkMNP
         ILyg==
X-Forwarded-Encrypted: i=1; AL+hErGxle/2v0XgdXeMzkIGasK2tZwx/Ky7txx/RUGm6MQgZXmxrLaqBEQhFzWBFj0iPvA5RgFQ6g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHkWADiRbjAhKjsQL/sIhEe/jZTd+KLu/09Br3dAwyrSS2BKs6d
	Kha191ns8HMi+/Rd09koos2YB0hn+yfneeSWDg9hHdqlnZdTUQpeXsqE
X-Gm-Gg: AZFdTZeAG+1uJJZzcdBbl1kX62+CqmAg+GZEOAZbNxO2+6CM5SO3ut6hT8R7AdjEFpO
	HHkf6iHA3NnALBN6yZbBq4TOh0u1Potm7Q9yQ21V2+8q50hCd4+Dg3HMpdTkWLnkGHRqd0gkDCb
	1G4CVz2VZDigCYfo2UcdezojJb0WI96rFOE9zbdONAYHFJs5VCRgrgtMJcQiW6ZiqmPPPPSAcVT
	71g3IjW8O/vUhPSiHJPrkp1DNPFT/JxQidz8RviW7mOkj4YvfAm5HDZvDQiRJa8UBoe8uIa9bXC
	IV+O38KlI86kumgyhUAgJ61HDEdO7Y4Q9NudIHCLfsQGu9F7+0mcK4K1ZvnUIYM12QMEI83tSWO
	TqrikQoOVbZhkfCD4bFIzwENMr9cg97VPBvNmp0T9GlRBRJ5t0wH5io82q2ZnsNKgU2xxHrz4uG
	gPcOMK5U8MLdHdm5sNcN2ICDzFPfVib4P4xcOk0WdVQmG5ElhLUYwBdn/szpCWN0ztMJtzUVeNr
	Xr95viGliDBsRFJ+tP8VzGUXw9FQR0cff4Bf6R3lFd4kpGOsoAEXw5xn1MtorQP7VjHu2KCeNFL
	GCKiGOXNl8QWd+L6Kl/j08gBFzG3+FTt9HLyVg5DTKfn4CkfO1GcHH61EyGZXAhTf6te+jCISxA
	vq44syAg4sRMW
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4211403eec.28.1797729620668;
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:20 -0800 (PST)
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
Subject: [PATCH net v4 1/6] skbuff: add skb_clear_encap()
Date: Sun, 20 Dec 2026 10:19:59 +0900
Message-ID: <8d4e9dd04e82c0546a5b50b0efad2d622cd8f96c.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

Several paths clear skb->encapsulation when an outer header stops
owning the inner-header record.  Clearing only that bit leaves the
protocol union and encapsulation checksum state behind.  In particular,
MPLS uses inner_protocol without checking skb->encapsulation.

Add skb_clear_encap() to invalidate the state as one operation.  Clear
inner_protocol, which also clears the overlaid inner_ipproto, reset its
type discriminator to its zero value, and clear encap_hdr_csum with the
encapsulation bit.  A later encapsulation sets the type again.  Use the
helper when skb carving invalidates all header records; the following
patches convert the decapsulation paths.  xfrm_output_one() also clears
only the bit, but it removes no header and is left alone.

Leave the inner header offsets untouched in the helper.  A decapsulation
can expose a remaining nested encapsulation whose GRO metadata is still
valid, as with the Geneve GRO hint, and those offsets cannot be
reconstructed generically.  GSO and checksum offload ignore them once
skb->encapsulation is clear, and skb_mpls_push() records new ones once
inner_protocol is zero.  mpls_gso_segment() still looks at
inner_network_header alone, but with a zero inner_protocol it fails
the same way as without an inner header.  Callers such as skb carving
that destroy the referenced bytes must continue to zero the offsets
themselves.

Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 include/linux/skbuff.h | 14 ++++++++++++++
 net/core/skbuff.c      |  3 +--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b403..c43b3c15be5f 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -2985,6 +2985,20 @@ static inline void skb_reset_inner_headers(struct sk_buff *skb)
 	skb->inner_transport_header = skb->transport_header;
 }
 
+/*
+ * Invalidate the encapsulation state once the outer headers it describes are
+ * gone.  inner_protocol_type goes back to its zero value; a later
+ * encapsulation sets it again.  The inner header offsets are left alone, and
+ * callers that destroy the bytes they point to must reset them as well.
+ */
+static inline void skb_clear_encap(struct sk_buff *skb)
+{
+	skb->encapsulation = 0;
+	skb->encap_hdr_csum = 0;
+	skb->inner_protocol = 0;
+	skb->inner_protocol_type = ENCAP_TYPE_ETHER;
+}
+
 static inline int skb_mac_header_was_set(const struct sk_buff *skb)
 {
 	return skb->mac_header != (typeof(skb->mac_header))~0U;
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 81d101efb8ce..e514f5d1d857 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7053,8 +7053,7 @@ static void skb_carve_reset_headers(struct sk_buff *skb)
 	skb->inner_mac_header = 0;
 	skb->inner_network_header = 0;
 	skb->inner_transport_header = 0;
-	skb->inner_protocol = 0;
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 
 	if (skb->ip_summed == CHECKSUM_PARTIAL)
 		skb->ip_summed = CHECKSUM_NONE;
-- 
2.43.0

