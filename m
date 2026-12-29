Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528829;
	b=eZJgGK3h1ExJJwOqHoxPiHRfAFKmmjMOFV4/EUSvG7RAFqdyxdoULe5SO/zhBmKp0fIo
	 A6WwbwIyWsEC6greyB/yKJ8+ynTQ7VYyXUlQaA2sNxn4vCC4R8GoL8QUv0Du0lJCU5JKv
	 dxSlcUiqtQ6m62td0HIy1xyen4hNtFpemWE4W6nav9yZfGddhIv3ly8JtW1AqOZZNWHLD
	 A849nQ18243uqLbP1JWCLUvocGP+uKNiTGIi3bAQZDRMAiMDHPHC5bnamhrNXAaJcIb02
	 gjPKejPTs71svj5DkdRcRcJ5U6A4kCbJEP6IMszCezcLRWihbiDKO2vuLrMJryOt1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
	b=0hc+XVmWNSvAghowmaLb5jVI9druIFYkwzqUwrhcpOgeP1xiGKXdRAKb6aNmF+08hLn8
	 P7d4o77AsVoxz0NzyvxG/1sTjYd0QNJk8k1XfjyH05xTk/oaALJZ4NcuYB5342wcRe3N1
	 38kZ/GWKbe4/BwnDHD4akPkRd3008BtHIXipdDBPrfWqyyTt6xocJedeVrf+QN8AxCEYK
	 dWfGLbAXIeHzFFnKOU9NO+5+LFgQHUjbT4+COqobK2znjhGh+XpkThBKKiA62dD9tdOzI
	 lPH2Z/5RUF6W1ombYI2bEZBWr/6hAUaRle3k/8WZf3c5EOzH8VCW4rEZwz+lX80aOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM+UUauc;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C618F606A330
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C618F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM+UUauc
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2815278a91.2
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528828; x=1799133628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=GM+UUaucGXMazur+nofmChUQE8ZSdvtv2CLLoxkevzlHSW9HUq04GyuqwdhDj2ygmc
         kfLbL10icOGbjImb6qjkm1ZfYLwN/0DOzwCvLFL2zyE6QKVQTWJppnS7dfNiSorCBxms
         VGc6mduyEw1xqG6Ch2vm6cMM2LDZEllrI+bhB/GHR70E8fPZOfci6kELz4pq1K8a7kE7
         RPtow/p93WnMzVABaK4bIBV5KTLTf+PA+LaTDyBeXup+Bm4oHMBf52ly/aPMZkcuKD2d
         fYBe1Chivrl6UPfXr+XXKLk8JauKOP/2SNgiNwZeL+tCY9M++wjN+J9zJ73hFSANIBSy
         3ttA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528828; x=1799133628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=fGz6l39EyAl1o23/LCTOb0cLQTFbSkRe64QG2k9s1C0aAJzYhodb0BXs/tZIXFUbPs
         /fggfIByCUuNJQhVYw/C/LrDiL3rulJ/sPpJiwNRgNeS0E8g0V7RZw7owbvy/OpIx4mD
         7OUbZVstiZRDtXaWYb5AUhIOteAd/uEIGrekOZ6R60/6BdemG2uPIRwx2xODPJEso9x2
         eOeHnXaqs2RYtWpB6kpYTWFTwrdRjP00Lg+1RqNT509KV0fCQxd1+aJkPcHtRw32HE9g
         4otfL/gwoYfMn7fxJQFJyJ4swPRA34Eh2lhJc2pY0Cb85DzjryDNfnns4jGWIV18iErz
         8IqA==
X-Forwarded-Encrypted: i=1; AL+hErHZ80nOknm8Zzl7vmzPdmIuOo42gNE27uN1DohwWa1H5vZhkYqf297CjhufXXm3hvpZMA9l3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGBYSqciENDFYcVJQul3nFAbJB4zi4yk6CvRfk3+TS+eM1HW6z3
	Y/5x8wCILd/lFVBYQ8kqf5S8Ft5yJ5gg5ni2wa3nvePfiWvTd29fqSD0
X-Gm-Gg: AZFdTZc3m1TJ/6JnwiO0aa/33/BKf3h4obthxvRZlQ+sUVLZK5u0Up6Z7MIL5Qp8x44
	pktvuUkAis7HclUTeZjcRe9/qRbnXNe839P8kaQcrjMNskTY55zgxh8JdcjzNZxgR5zNoteIlM5
	7D1iQ6gRvNZs5+v9nbu/S6oi0vAWl1rDSDplvxYOwE4MehU3B8AlVhpBJ1jL2q41UzBnUOiqElu
	Sz6YygOwd0lsPK+WKflry00gJiz9tsEbPSYwnkRhTsrEKulztCVBl1UidmRVeQP78vpnkjjH6di
	o6pog3emSE2ZAvzKV/qPj24j0lv/1m7lljvBwdRF/U5XrZcRYjr7EkJt18QmRjQM91CDNhofJPm
	oUG0jK+1FSI41Qy98DA7f8zqqVkeZNJzM5LKcAffngH+zzwHe9aCmEoaScPYE8VObFcZ+EDGDnN
	gvqaB9F7JOf7wN001jHFwdNzB/qA/4ObyOqeC40k7pnxqTDuw/7uqiWVKJNZyklpKKSu2xgK+D5
	e8g4PylFZ2rWxEOmweFlu4M1E9ppIvSZhi+iRmOJ4RroJ+MHfbzfiApQxQc6QZwMcUolxbfYq2a
	CG3Y26EDffvuesa3K83jOxbRgRn38ZcFqM8xQzS4w8BbbGTT5bk+QVhJ5zLg/rg3Vg==
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr17189291a91.34.1798528828039;
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:27 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 2/5] xfrm: iptfs: don't keep the device of a partly received packet
Date: Tue, 29 Dec 2026 16:20:10 +0900
Message-ID: <20261229072014.142-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

If an inner packet does not end in the IPTFS packet that it begins in, it
waits in xtfs->ra_newskb for the rest. Its skb->dev is the device that the
first piece was received on, and nothing holds it. If the device is deleted
before the rest arrives on another one, xfrm_input() receives the finished
packet on the freed net_device:

  BUG: KASAN: use-after-free in xfrm_input+0x4b40/0x6950
  Read of size 8 at addr ff110000078d4108 by task iptfs-reasm-dev/73
   xfrm_input+0x4b40/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20
   xfrm_input+0x251c/0x6950
   xfrm4_esp_rcv+0x73/0xd0

gro_cells_receive() then reads dev->flags from the freed memory and either
counts a drop through dev->core_stats, or queues the packet, which goes on
to __netif_receive_skb_core() with this device. An unprivileged user can do
this in a user and network namespace. The time to wait for the rest is
configurable, so there is no race to win.

Clear skb->dev while the packet waits, and use the device that the last
piece was received on.

Piyus Kedia mentioned this place in a patch for the same problem in the
reorder window [1], which leaves it alone. That patch is still needed.

The fix and changelog were written, and the bug was reproduced, with the
help of an AI assistant (Claude). It was tested in QEMU on x86-64, on
mainline and 6.18.71.

Link: https://ratatoskr.run/netdev/2026/12/18182382 [1]
Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: Piyus Kedia <piyus@iiitd.ac.in>
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 58bcab8104a..0c228faaf67 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -843,6 +843,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMINERROR);
 			goto abandon;
 		}
+		newskb->dev = NULL;
 		xtfs->ra_newskb = newskb;
 
 		/* Copy the runt data into the buffer, but leave data
@@ -937,6 +938,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 	} else {
 		/* We are done with packet reassembly! */
 		iptfs_reassem_done(xtfs);
+		newskb->dev = skb->dev;
 		iptfs_complete_inner_skb(xtfs->x, newskb);
 		list_add_tail(&newskb->list, list);
 	}
@@ -1164,7 +1166,10 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 		data += capturelen;
 
 		if (skb->len < iplen) {
-			/* Start reassembly */
+			/* Start reassembly. The device may go away before the
+			 * rest arrives, use the one that the rest arrives on.
+			 */
+			skb->dev = NULL;
 			spin_lock(&xtfs->drop_lock);
 
 			xtfs->ra_newskb = skb;
-- 
2.43.0

