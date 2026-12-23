Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033040;
	b=1DBl21vhIcQ/A99nIsWrL9tyHL6BIqKjKyYfxETl8uGSdrlTiRjLjYZpePGVed0/L4g+
	 //6Ljh1boGzsvGNNEidLinhbnqKyqCmL3lTwfiEYKy85SyH8fI3hnHkkc0KZT0fl/LVth
	 tvFLmQYPVDClEuoIJKszaNRmFROzJmFu7Cvzu904yZHjrdqTUq3Xhffqu6dbRcNQLJRIS
	 QO5r3jxAiqUOE/MS3wnr3TgeMMVZhRfKjejU2xtV89bxgIkIhF4jW/ibklFiCXJlU0ai5
	 cywNjKyvfwOdRssgESVrvQkZzRxdFqeQOaVS8CedavUEDsKhaNzMtXSHzPl+YR1tcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
	b=fe+EzAv2ES0yJtFuhODWAAEU6aAW0ZqeukmVAymD96flWGE4G8mxke54Zv6eE9r38d67
	 qO1HRXy2kkwzn7V6AO1/Bbq0m9RTzpRPZkp06EhlAjxP/cdWBiDz/9lLnVgdAgnq/z8+6
	 moBSJOvq+Ftr7KKxNyNA4iBtwvfdBysKlQCwqwFByviAHIThFmUKZ90dLPkI/8eTqn66C
	 C1c+1duAQHMGIpe+VE7L6o7rr240SuP29x4UomzbPYYnxRXkvU1sAnMZVsczBWDVrDws9
	 4jCW/AdQGKP4gxC6RR7816XvdG9zaNOK2+E458HJ9SsSbFZNVnMDyzPazs/X8wmbazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=WOp0IAJB;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0460F606A680
	for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0460F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=WOp0IAJB
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f59c999af7so14709435ad.2
        for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798033039; x=1798637839; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=WOp0IAJBPr4yAYrjMz7uhH9nn0Cij6cw60oMPTs9Hl0YtLBLAIlyeRL5igZv+Vw8Jz
         POLkBbnDFJu2rTbNpa6lC4D+DaFBtZYwZVopLdajWBrfWVeBZG5S+y0sqi8gMpxSrSst
         0V6058N5WGPk5fv9zg3JZniAFPASK4JqYuj5atzxMiLGW+O4ItlGio6p+9JjYdm2lS5m
         QlC70Jz8mxeO+ap3enhrVuLYLa5RK/dVI1IMh1X6pXdYrHMtoMdQ3NKm4M9Guz8/lEy1
         dcA7dqOuSomKD0G8sr+bWnghGxfZ+dsuGRYO3LKfFC1vsKU/CEwnCW8mZV2a07dDG9iD
         KSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033039; x=1798637839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD51VfQA7tE+QqloGlTEVOweqCXrZKIFQdNL0vY7rUw=;
        b=lb2fcvFoUymQZKa7KPEn/cnn6224W+5s9YBn6W7rd9JkAbEbqMvcSTbbkPWClm25b2
         yqwPzv4x+YNpHbAf/n0u2d25yzNtUU5DEsyPDSeUgprS2u0Q8qfXPRh/E0971NJeSlEM
         ZweyfH1Wfv8SJv+7T4QIsvHNVzk160jBbdFXfqSqwXRN9fGG0veewDCxs8m+wVH1tyGF
         EYz9T6zIbvncoW/LfdEYC+exgwIdQbbWE7exFP4xXoRxKks7mP3iE+dv87M4DBZZYXXA
         nCxlFYkmMgfmAyxXxq0sp4cGts6+mycZLTeUkdQM2jZBX9xLoHvNxPxC/jea+/cpb7T5
         g6Og==
X-Forwarded-Encrypted: i=1; AL+hErHeRUmpCFwETMLqkQFg6GzMLmgKNEpK8NrdjIXasaMUMeh+qFltunzahkCHKvWFjIAzGUbSLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGh4aYRTN7Krk7LJg/CWgva5Dqb0jIXywjDGdkEM46EzF30x+g7
	PcCzLwuZ6LflsLlJnOZOzUNRN0qwcSCYN4c+bPgYvAmBCq3B5v3P1dH9oScjUgGY0/N4
X-Gm-Gg: AZFdTZeSQBpJdlYiULeXH2L0KoFJT5JJEcpOxifDSKFHG2ZC6vDXxjPo+OBFT5xM6qp
	6T8b1B1yI2/LZUFPHt01g+22H584U+X6tO/meh+rngT3GV/6uFQJOhm1/iX+YxL946POK9U2n2A
	AsP8pT6ez3B5heDsaBwdZSGcQur3gv489Wd7VvWbzuIy+Fp/mdBBO0G6UuWwM5a0SXQpGfpt9yL
	gvSCI6lXGvuag+LUxqnZSXMc7Rxl2eaZ14CKhjSY7BO+kjEoN9BpmSdXPn27GtVYnxSZznpgKyF
	86ppYidPbanOA5LzmYPBkCIUUxbdIiA01eLQia9XQ4t/RzO4DJza57FXre8xXFtticimQ8q6tn+
	UzvF3c3W83V0yeI2iAYB/jAS9LMWijQaPyOVjBk9eYuWPdjG6y/IDy4FL6XmSiUpGkvTTEjikiu
	yr16fhdyhHxlgwu4cV7WBE/qghfGuuDaxlzi7sPUtUb/+k4VAE1//+R9lMvEGM/7U8msxinu62c
	9IhUV+eS6ZTC6wtXiaspq9BMmLHM4GDaPYgHUiK2eKqE/zWl4OZRt/E5FB6GnSW/E30gmDDawA0
	0vamWOYTP2DfPkLGfy9MFEs8/FwHFIoA2jDiENVCAhQKeA==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr4846972a91.7.1798033039214;
        Wed, 23 Dec 2026 05:37:19 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm22531035a91.15.2026.12.23.05.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:37:18 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Martin Willi <martin@strongswan.org>
Subject: [PATCH ipsec] esp: fix KMSAN: kernel-infoleak in XFRM_MSG_MAPPING
Date: Wed, 23 Dec 2026 13:37:12 +0000
Message-ID: <20261223133712.1709824-1-piyus@presceralabs.ai>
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

When the source address or port of a UDP-encapsulated ESP packet
changes, esp_input_done2() reports the new address with
km_new_mapping(). It passes a stack xfrm_address_t with only the
4-byte a4 member set. build_mapping() copies all 16 bytes of it into
the XFRM_MSG_MAPPING message, so 12 bytes of uninitialized stack go to
every XFRMNLGRP_MAPPING listener.

  BUG: KMSAN: kernel-infoleak in _copy_to_iter
   skb_copy_datagram_iter (net/core/datagram.c:535)
   netlink_recvmsg (net/netlink/af_netlink.c:1984)
  Uninit was stored to memory at:
   build_mapping (net/xfrm/xfrm_user.c:4631)
   xfrm_send_mapping (net/xfrm/xfrm_user.c:4658)
   km_new_mapping (net/xfrm/xfrm_state.c:3038)
   esp_input_done2 (net/ipv4/esp4.c:771)
  Local variable ipaddr created at:
   esp_input_done2 (net/ipv4/esp4.c:768)
  Bytes 64-75 of 80 are uninitialized

A user who can create user and network namespaces can set this up and
read the bytes: one ESP-in-UDP SA, a listener, and a packet sent from
another port. In one of our runs 8 of the 12 bytes were a kernel heap
address.

Clear the address before setting a4. esp6_input_done2() copies all 16
bytes and is not affected.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 3a2dfbe8acb1 ("xfrm: Notify changes in UDP encapsulation via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested with KMSAN on ipsec/master 40f7f1195869, 3 runs per kernel, two
of them as uid 65534 in unshare -Ur -n.  Before the fix each of the 12
mapping messages carried stack bytes and got a report; after it those
bytes were zero and nothing was reported.  Reproducer available on
request.

 net/ipv4/esp4.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 1bb7c4b24cc6..9f7d63b22d19 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -767,6 +767,7 @@ int esp_input_done2(struct sk_buff *skb, int err)
 		    source != encap->encap_sport) {
 			xfrm_address_t ipaddr;
 
+			memset(&ipaddr, 0, sizeof(ipaddr));
 			ipaddr.a4 = iph->saddr;
 			km_new_mapping(x, &ipaddr, source);
 
-- 
2.53.0

