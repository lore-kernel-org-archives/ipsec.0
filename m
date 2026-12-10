Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889084;
	b=4jiJ8Qga27Lx2kV/CO0s+rU2CDCb6O9DW8JqOiH+9HPq0V+vQP1+2pme/oDNl2o4YJpo
	 8D4KBTo9EikPDh6VR61b6WkxELOwJu6ECu7IUCjNRP0LGMk1wUcKGBCPKhAcbfbQjbgIx
	 pePIZWQsKWDM4OnrIoOj8V3GhkiQBhCUDTRyVwA4+1MWzIU4w9pF/Xct9RLK22gn99Z7g
	 GVU9IVyJXWNMr90nA1963+mQsSO5kViClf7jzHp8XNDWgq1vFUXCnxV18XbpEZ2aLuTFb
	 RSpHbfgrtHPhKTFQK4hgsoQ+1t8ErpIIbJvlrVMyE8vwliwYLjpaXlSQNI1I6FB8fWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
	b=oQtBjWHKlTBVrezlN0VrSh9J+jvRT/7SItq/nQel5mOs5fpWgnzWuWpzzL1NCKYVxF+6
	 3a+qZzGGxdyaTkVDn12FpnyVELq7os4lGkktS8esVGxRp5MeF2Ttg5+3One8w4nzYZUAM
	 5ZW+H4D5WZWiMhoq5OFtkabZHUgkuJgzHGGjzDdYABaM8iy2AG7jNad0nKgJxKXAAUArH
	 PmamSKZpt0q818ImKIcPjEa0EYJTgOrVA5QAo2OzYax1F9gX32LVkkNowYcJP7S/2I8T7
	 jHgG/55jfTlKgYIx6YUT9dRGeE4AL5ZQL5kGh1qHxZXLsJH9YqwmIK2h1XGWiwgi19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="JdU/0hZY";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02417606A31A
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 07:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02417606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JdU/0hZY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f05bc71e01so11159915ad.0
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 23:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889082; x=1797493882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=JdU/0hZYSbO4qnPdWT4BvPkWFtji18sla/OapxCxdckZsNRVdz455zuL6itB6aCAmN
         ED6qRLbyzGZU8QrYcQmyAy4JfOkp827oPckxXzsChFP+xyITNUVVXC86Q9P8uiRXVSNQ
         W+BJxlKqXxv3ts3T9gEe2xD2i4J2nhztcRJC4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889082; x=1797493882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=n4j9Fzm8nysNq8V5/IA7hJx2U/I0ZwHUe+LDahQhzM4ND+BOhjyAGfLBZ1++HiSenl
         hNcSqEiI1oJzHWHlBkhGw7i3OgCNbnaGyFdcYaPbykQuXd72tcqwIzg+5vm3Gf3Ngr+U
         YCHptAvp9mXY4cOr/BQjX3GuitgqKyIMSzZix1Ui1ZA1YXVl3jWfZ9wbRPfcN9gF6vsI
         G8YHb+/vrNGoxnZ5JSHdqAxc9YNZeGOtBz2dtWkGgTQBy2d7EQo5WiMKht5/OMQJjTwW
         n89gAj9sUwc4daM8CenDl7ZraS8xL5Za4r0PKYM0CbboC2fsrjA44ueZbE9swx2pVBBY
         uzNw==
X-Forwarded-Encrypted: i=1; AL+hErHNMvVVIcXFAPo0R/9w5zmpuEbwRoJn8AhHGQjyLsLe0inWlu6Z698eVmpLYtGHsJ3QV/5EVQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVd6qd5w04GYzjd4aauN5/qS668L2TUXbo4ub1o0MH9dEiRD+Q
	PpIxsRgeVs6bkG+KTC9SeAzll0dIDLqJiycJBnvOcBAf8pUOCMzjUXZPFRkseYuntbo=
X-Gm-Gg: AZFdTZcr6Y2Yxpm2ZtOo8E01Ahlo75YKFyLcFYOb9y4Ci9HPl+6jXy5b/gHGnbEKS9P
	4gYJ4s5ptJTkmnOBRYDaVWGJ2UCHHYpV3JtgHoMPk8yvcntjV47CV9azWF3IAxmXRrsJ9f7rznb
	NzP3M+ueo83pQJ6PM441m8twxdp2xIDSzHQccSTyNLOKZt+aNYdfqE8QlwanzNoqtCS44VbjjfG
	q4MZiRiOtnDPYV/UHrY3Yzg3feENQBhrPldciPXsCX9m1ubuwMofjsnQFHsbPSEW/B1WPE3UPby
	Yw6m6ur2KfORiDHVR1HpcX8iwwD9C7Mca04VwzNLpTyEBic+URL0LlU1/kbUoMwR1JWu3wekelT
	WXE+zEO/g7rHA5Sbw37ZQjJDfkGOER1+aspOsDejRw0e5ao29vw16rhPrOzXoyilncO783/Mp1d
	GYKRn2wR1PzRHCt7xY3OTyveVup2YYXHSwrhLpxh/wcmU+9qeq3ma5okHdJ6uaV3NNAgHv5xZFB
	LF5hHeFWmoM1Oyjp6LMhSNrj+HjaGg/PeKeWSxNYFON9ytTkeA/gz7+37azTppSk3uW1nI1MLVP
	Urtu3WQwLCP+hqw3L130irjU5tcuKKYShtPbQnlvm2SpM9XqBj0oeKE+VTp645jjyvBnEhhImVu
	D8HxCh6Jxg1arqZtR1MgoZ4Nkd+Gn/FzP53SWunkWjw18umGXs9Z0Ez/pNMO37pow
X-Received: by 2002:a17:902:fd8b:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f42c58cbb4mr50722895ad.38.1796889082425;
        Wed, 09 Dec 2026 23:51:22 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm33710915ad.55.2026.12.09.23.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:51:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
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
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of the mac header
Date: Thu, 10 Dec 2026 13:21:14 +0530
Message-Id: <20261210075114.2258219-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When __input_process_payload() puts an inner packet into a new skb, it
copies the outer mac header in front of it:

	skb_set_mac_header(skb, -first_skb->mac_len);
	memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);

The new skb comes from iptfs_alloc_skb() with only
XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
checks that the mac header fits, and it can be longer.  For example,
when the ESP packet arrives through a pim6reg device, the mac header
covers the outer IPv6 header, its extension headers and the PIM header.

skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
than the headroom, the offset wraps, and the memcpy() writes mac_len
bytes about 64 KB past skb->head:

  BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
  Write of size 248 at addr ffff888048ff4f58 by task poc/9634
   __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
   iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
   iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
   ip6_mc_input (net/ipv6/ip6_input.c:640)

A user in a user namespace can trigger this.  We did it with a pim6reg
device and a hop-by-hop header in the outer packet.  The bytes written
come from that packet.  In one run they landed in a live struct file.

Make room with skb_cow_head() before building the mac header.  If that
fails, drop the inner packet and count an input buffer error.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
Through pim6reg, as uid 65534 in a new user and network namespace,
mac_len 96 and 248 gave reports before the fix and none after.  With
mac_len 96 the inner packets are still delivered.  Ping through an
IPTFS tunnel over veth behaves the same on both kernels.
Reproducer available on request.

 net/xfrm/xfrm_iptfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..deffdc00c1e4 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 			skb->protocol = protocol;
 			if (old_mac) {
 				/* rebuild the mac header */
+				if (skb_cow_head(skb, first_skb->mac_len)) {
+					XFRM_INC_STATS(net,
+						       LINUX_MIB_XFRMINBUFFERERROR);
+					kfree_skb(skb);
+					data += capturelen;
+					continue;
+				}
 				skb_set_mac_header(skb, -first_skb->mac_len);
 				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
 				eth_hdr(skb)->h_proto = skb->protocol;
-- 
2.34.1

