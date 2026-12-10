Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861830;
	b=oLf06TVitJdgVMG+t7eLb102g12eLsVgUZ9pAvFXdY60P8YnjnWgkBJIXaAoD8/TwCy2
	 6RVz6tm/A/uHtmlu9gFLNAWmdBHgGDn3jjFo9zeSjX/MFBHoQNQnyqUtbZAGnmzhG1nU+
	 5J3ylp3KMiwLRwhf0h1dhUqz3RBl0a8DyFC3/6Zj8Ag4Am146UViuV/ZrNW9LHyjNTR+C
	 +srHTijZyWzASqXuDDm+0rw8Zknaqth+l7vhYSw/eVltQSZG9hypzvV7NzNSj2BlzIDW9
	 D0NNsDVnJvkXkt0AfxAi6d6CaX4J900Ti9mVC/QtV74wcOFXCaAeyO0CzrXrtt/DAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
	b=iRTsXjAcFb+ZS61MvIMWMr0Ag/iy84hl9/wmBuS6RAFSSpg5Vy097AbTt1KBCqiUG5yL
	 AtEntzQqJQKbGgQygZpt26vsoYLLmgg+Au+xzreqoA9cvOFrlISSuhSn1GFsVP2qyM/sh
	 fU7otq3XAY51G2xYIZBfPKo4LJWf9/WODF2l9ZI1kKS8s0TKhEc1+VXroxFkRCQMTwEre
	 aWZitT1Hlr0vRBu7lfIjHeqB0QfRX0j9/g/AFfrnHOOqlXzg0/32QGXigvwh5t65ZywLT
	 YBTJkFTM0ZrzhJ3nekZvAaR8FIgwFLRVAcWDo5b3+lEULnR4Sts5KLR6UX9EdoaLd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipl+Sb4b;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5DC606A693
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5DC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ipl+Sb4b
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so260083a91.1
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 16:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861830; x=1797466630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
        b=Ipl+Sb4bdfwoOtpdgpYBppjRQtIfrMuAwu0EDX56wCiO9w2ohQV7jKJawEPoi0Sl62
         eJ3tqFkLj/1Ae3iCfmH7U13Ecemh8SKs8gz+Dsta0FFCJgYQ536IqOGKniHFwUSDQWY1
         xmL1aC7WChVb8oKA5wowIysYTlgYyf/aiGHHJ3rXHFpY0teOieLGduRTJ8NQ2X5AQJMY
         k6kcJEWfRb2Kp2IrJ90g8QyigCyM/4MWVHCvK9nWFfIOMvdwgrcBPdHg6dBD41i+lpGl
         viA0YAKFuAQ+WdOYbTvpFCk3bzZTIOJpmhfmBKwWk419zbmmXCUw7UUnA9qmvQanb+cU
         T8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861830; x=1797466630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qjxZDZjgHqQLB+rjevY51VL8MgWtRZa90lne7HZxBk=;
        b=HvdnwW9qzp8hcM9jHSK9GlPw6G6mdB+42Gpvn1wiaTBpt4dDI6sHzkWS7lTFB46cCz
         BpscQww/2M7GwugyaxTeuMZesNETIJsO0ZV7e7OMfsfQ2lb+g0MI6BTqwOr87oLgWPdf
         erhm7VXCymKyo7U8/vmie3vTtQ3UNV1FHG/bUEWcYPQyAJdi38I2H+2OFhNEbIaNWo69
         YQJQpEGdYkTY3vps01Dl4sHHT7c0PFKh04UYbGAnoODR/Huuw+9QmQgtgcQ65JhCGx++
         rJ+rEMTIypvkngYmbfgpz8ZvLPjBIQ7Lr5hOs4MIaglhNy+gHDSiRPVWHu/xaMwlJ9fV
         kKuQ==
X-Forwarded-Encrypted: i=1; AL+hErFZYFtyYaCYn3TST6B9nri/zZzM+ncWDWRv07HONfF7oZ2e7MnkvRBCFszNT5ft9FiOL/LUMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEbh0Ra639YRlJ3TFi1aNqMe4NrwiDZjAtqs6pZI9l/aaAYoAW
	x7GcKV5tM/PHlJcd8ylGp2/cVeXrpRncSr5Yxq++fCszOI2RzxeD1K1I
X-Gm-Gg: AZFdTZcZC7hn5Fk0fNZBOylOEdoDYLpxESNXv/2wM2n7s/WRmro/4XimLYNSRFNek8N
	kCRgP+7CUdCFC7IMQkW+Oos0s7cIgeng6NRmV/XQREq0YmfyWBOVg/Fna2yY79jaRXyT2HZrNvf
	W727CdfOXB/hoXkvV4FJ9x6XL5ZVKlG15pNwJfcWVWjPxqQISl6b0BgJga2/pGzpGdURnP7l+Uw
	ohKztKYyUzM4UE6BHr2G+Rm5F4PjMapUoLRvgOkb5yqsvUQRbLhVarvIXD42JnYCXzLAX1lTZOS
	sBxiXl214K+rIHD3o3kjFuA7WH88MmLA1X9pEwqv5nDxrnY0+okvIC9eOPD1OGn6LCc3+DDAkvY
	74cLn3tz0qFyQ2iCflQwmWWes4JaHV4jv3g6Tf5Jrd/J6asl6JQxg/S2n4d8o32IMgT1WY7exGO
	B+9L4pqOdW0d0OilHZaFX5E93xZ1Lth4OZHno8BUUsDCnbZfeXB9Ns3Y/Gr41BhhsEVZUk8kX4d
	8rtqf1DMpwFDGAJLvvM6Z5tCEt5FA4x41pVwEFwuk4T4fA3awlX5u4PPI4vnvycVTtT82GgeNKZ
	6rlfDK+uBs1A2Lbp7lzyCR2ICe1uz31920Lx7lzXyS5mo7ekpKhvZE73BRo46Z334r8tSI+kyeP
	K8pwOR6vA70GNJ3SQxI3HUK3kn0JAuOmlrYg=
X-Received: by 2002:a17:90b:2804:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b87f09625amr5084224a91.0.1796861829755;
        Wed, 09 Dec 2026 16:17:09 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:09 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 2/2] xfrm: beet: refuse IPv4 packets on states with an IPv6 selector
Date: Thu, 10 Dec 2026 09:16:48 +0900
Message-ID: <20261210001648.1707-3-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

BEET mode reserves the room it needs in front of the payload in
x->props.header_len when the state is created, based on
x->sel.family: only when the selector is not AF_INET6 do
esp6_init_state() and ah6_init_state() reserve the extra bytes needed
to replace a 20 byte IPv4 header with a 40 byte IPv6 header.
xfrm6_beet_encap_add() uses the same test to decide where the outer
header goes.

The packet that reaches the state does not have to be of the selector
family, though. xfrm_tmpl_resolve_one() looks up every state of a
bundle with the family of the original flow, so when an earlier
template is a tunnel or BEET template to IPv4, a later BEET state with
an IPv6 selector and IPv6 addresses is handed an IPv4 packet.
xfrm6_beet_encap_add() then pulls the 20 byte IPv4 header but places
the outer header as if 40 bytes had been removed, so the ESP or AH
header is put 20 bytes too far forward, over the start of the payload.
For a short payload esp6_output() and ah6_output() write past
skb->tail, and into the skb_shared_info behind it when there is little
tailroom.

The state has no room to transform such a packet correctly, so drop
it. XFRM_MODE_SKB_CB(skb)->ihl is set to the size of the base header
by xfrm4_extract_header() and xfrm6_extract_header(), so it tells
which family arrived. The error is counted as XfrmOutStateModeError.

The IPv4 outer header side needs no check: there an IPv6 packet on a
state with a non-IPv6 selector leaves an unused gap in front of the
transform header, and nothing is written outside the packet.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude). I triggered it on
unmodified x86_64 kernels in QEMU with a reproducer that I can share
privately, using two ESP states. With this patch such packets are
dropped and counted as XfrmOutStateModeError, for two ESP states and
for ESP followed by AH, and nothing is written past skb->tail. I did
not run the kernel selftests.

Fixes: abf5cdb89d09 ("ipsec: Interfamily IPSec BEET, ipv4-inner ipv6-outer")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/xfrm/xfrm_output.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549..eae737481 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -367,6 +367,15 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	/* With an IPv6 selector no room was reserved for replacing a
+	 * 20 byte IPv4 header with the 40 byte outer header.  An IPv4
+	 * packet still gets here when an earlier transform of the
+	 * bundle changed the family.
+	 */
+	if (x->sel.family == AF_INET6 &&
+	    XFRM_MODE_SKB_CB(skb)->ihl != sizeof(struct ipv6hdr))
+		return -EAFNOSUPPORT;
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
