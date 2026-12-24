Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798141382;
	b=qQxVxG1RvQVkc6z/SWClgb0JqvT2RgAaIJoCoadve7QbXU5GcF+7v/wy2AuW2r8XZD6A
	 gVSajaWlWGvLb9OAHiHhUykSk9gy9wBOaO95CEBymHz4P4/qe98zh93NvWvgrfcaXzxCm
	 Y44djMizBK9FAI/ksGsOgY1nO8lrG2zi72ZwfWxUFHXdTqzzYzgKOJBCu7cZpLpynGZeO
	 uJRaMjkZ2/TU0+QGtzts7ZXPkCiN2myh+HWLID7Pkwgq/OUrFsWuLRh4qiaf0xW+Pnitt
	 GhViuWcQdP7FjhmIL2uIR4jYd0M7GuwKgaMEunwnVPvSQxBVcxocVbpn4SOxFSHEqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
	b=aPopV/dD1Os9jmRX54oNNJG/ULxev+3j9yzerSt/RlicOUH2cYXiQOzyyuNQk/edBAxg
	 wINZ6v6ltd0Sn3gjDKRi988aeWphlFCuEHkv7NzzuZB7yTrGQVf+9GFgHvQA7cSBBPzIu
	 ltjpNs9tlJX6oyUXHuCtdfYQANrVdy1IdR6IukPOQwCUAHKS8jkZ7IKu8P2VyhLLBAkTo
	 l1XO6NU/4UrqivohLnxKn0qyvMasZ/WqERG0JgotF5yPxsQ04t/3u7mwtoPzarcDEB17q
	 UUV89wzJJEY5LmZ1KknrocPaKevdMkE8PZsq6NzhK/WF32N/nYw0w2/PmYExoKvlb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=qZST38mb;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F95606A320
	for <ipsec@lists.linux.dev>; Thu, 24 Dec 2026 19:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F95606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=qZST38mb
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso1479550eec.0
        for <ipsec@lists.linux.dev>; Thu, 24 Dec 2026 11:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798141381; x=1798746181; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=qZST38mbATVt2TWNNRw/jTzPdjlFnU7NxJ6NDNXd+IZiQS8r55L5tP7aIqVWK4Lz6w
         qD9DcMBykPsgHunTCYKhXu/W7xT3cBA46331t4jEwquvvdvyTT6KwXssq3MUBDsigWPY
         52zhWhAxYHBVEF2SvlD+s0QHBbIJFEGUWu+1m1bu+G3auWdMtTxCENsQloc4u3t90mO9
         ozYa6Lz266zbHJRYalfbLNfRjoHnCSTkSC2f2H9ln89fC6KfjXgXXgGfo6AhQgULVGf/
         rrYM2kD3yb9Ehg+Hb8yHsOufy6uALizjPiLp24KQwa/NebucoKaUwnF2SzfZaVCkE2BZ
         WFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798141381; x=1798746181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N449WyJh7qs1OO/voRi/iJO5ft4+0MYmJ8z2rI9gFgQ=;
        b=FQtCxyllkv4c0PdKvkf8lUjKh6Jvz8wxhYtgwVDMTghHwwnbDhMl6rJIQClqf9nWv2
         IHUT1LKRiij4qJaggnpc/A9NjsmjNQK0fBDfxLKlpW8YNudqCqcS/09HfCHfsU1KzE0e
         4QuM5YyJZgfNYcTckFjIsBLCtb+UqWT/wariWhbeNTzuVj3kgob3ER+5FhYydvYEcenK
         OklXZMOWyMA1DxFFsP1m6BhQeV/+WuqPNr0esyJ8Ta3lpZ1SsLTN6edxHHHMzjDdW7dh
         235i3mIyqVhUSJXe8FFFfFr/cIEr/QAaIdqmG0CMzb6QjK2YD+DP61NyMCqM4DEUPAV9
         QcEA==
X-Forwarded-Encrypted: i=1; AL+hErH63rr5QI0fW/rZXGq4IfDtkSiB1GMQOFyfmc3PHcYCfs+uH08ujqWVf++07w7lrFh3PoafCw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEx8z3yRCafwlMttFw0b+HDdybm7KMWdGzPyirVIKsW6jOyxLPv
	cVxlB2ec5QLKVxSpwPGaNH8l9NYlqS1GIoJsDK8diPhVp//7JPZUIui58tAtrSWxDA==
X-Gm-Gg: AZFdTZeUahgJyDd19Odnp8D0biZfwVcXqvFKuFZ7wwfs3wf9aUEKTsX/65byQRNgEeO
	WYAp4pB0/fn0I7NaeIjA8aezvw31J0a79eBfffYFZ4/619v6sw+rIqK+6zH8EKMEHqk9K/4kFcu
	O3selPO0Zfkr+2CfpOMeKmlpQEEn7OOh2R3in+VcHHHm+ocdWWPxjOj+vAWIEEya9896Wt6pZm9
	ZBIphzc7zicBlgSqTrKLilFmXa5MMRrzGnNdiY7DImBl4qrSOqYvPJxXZqzoitKGOHj31neZcbv
	tt2Ok2UE6yl1Ay1LBkcSEILMeyPv2cB5diFIJy76DZC1wH76uNa+XX/woHUcC8OphX7HIW/9ddI
	np4wR8N1BisQ2lAq1ggiGNsv7kKvDWKxOvWkp5kKkx9KXChlTU14eTdKNNmUMAGVKCWROD7lD3J
	vLzCwPUAPrXYNMgGgO0T2Nx1JsGPHTeYYt6LX7y4gOlIXXBcAmUCU5aSvzc2K0dmBQYTuDW5AJk
	xO+cj1B5jXWz57jcV2V8d0a7Oevpd2v7SOGM30TL6x8lKdTOJD+NNel0I6Kw9OT8JPl2umX3cVh
	kVn4q6YlZNjQCsYIMtER8K1EoKbpDeyAf909eBF8sswLD1NmGNbiq43uIn2ymrC2kcm3F+TI4RJ
	mVljbn1gC8R8=
X-Received: by 2002:a05:7300:5383:b0:38a:cbdb:36a2 with SMTP id 5a478bee46e88-38b277cf0c5mr14000502eec.24.1798141381286;
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm13115931eec.5.2026.12.24.11.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:43:01 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+300a988eece0cda0@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: do not let xfrm4_transport_finish() return -EINVAL
Date: Thu, 24 Dec 2026 12:42:59 -0700
Message-ID: <20261224194259.3815118-1-xmei5@asu.edu>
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

On !CONFIG_NETFILTER builds xfrm4_transport_finish() returns
-iph->protocol to ask its caller to resubmit the decapsulated skb as that
protocol.  The IPsec protocol multiplexers in net/ipv4/xfrm4_protocol.c
read a handler return of -EINVAL as "this handler did not take the
packet", and EINVAL is 22, so an inner protocol of 22 makes the resubmit
directive indistinguishable from a decline.  The loop then passes an skb
that xfrm_input() has already consumed to the next handler, which reads a
stale XFRM_SPI_SKB_CB() and dereferences an attacker-controlled offset in
xfrm_input_state_lookup().

xfrm_input() always consumes the skb, so it must never return a value that
means "declined".  Skip the shortcut for that one protocol number; the
packet is still delivered, via the xfrm4_rcv_encap_finish() path below.

  BUG: unable to handle page fault for address: ffffed102419c754
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 1000 PID: 199 Comm: exploit Not tainted 7.4.0+ #32
  RIP: 0010:xfrm_input_state_lookup (./include/net/xfrm.h:2008 net/xfrm/xfrm_state.c:1258)
  Call Trace:
   <IRQ>
   xfrm_input (net/xfrm/xfrm_input.c:595)
   xfrm4_rcv_encap (net/ipv4/xfrm4_protocol.c:84)
   xfrm4_udp_encap_rcv (net/ipv4/xfrm4_input.c:168)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2461)
   udp_queue_rcv_skb (net/ipv4/udp.c:2501)
   udp_unicast_rcv_skb (net/ipv4/udp.c:2650)
   udp_rcv (net/ipv4/udp.c:2727)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207)
   ip_local_deliver (net/ipv4/ip_input.c:268)
   ip_rcv (net/ipv4/ip_input.c:623)
   __netif_receive_skb_one_core (net/core/dev.c:6504)
   ...
   process_backlog
   __napi_poll
   net_rx_action
   handle_softirqs
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 3328715e6c1f ("xfrm4: Add IPsec protocol multiplexer")
Reported-by: co+300a988eece0cda0@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the crash on a stock latest upstream kernel.

 net/ipv4/xfrm4_input.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/xfrm4_input.c b/net/ipv4/xfrm4_input.c
index f6f2a8ef3f88..eea188b74e18 100644
--- a/net/ipv4/xfrm4_input.c
+++ b/net/ipv4/xfrm4_input.c
@@ -55,7 +55,7 @@ int xfrm4_transport_finish(struct sk_buff *skb, int async)
 	iph->protocol = XFRM_MODE_SKB_CB(skb)->protocol;
 
 #ifndef CONFIG_NETFILTER
-	if (!async)
+	if (!async && -iph->protocol != -EINVAL)
 		return -iph->protocol;
 #endif
 
-- 
2.43.0

