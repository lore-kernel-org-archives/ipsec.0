Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969136;
	b=HfmXAV36C9vgZCY1uzAwbHFNBuTWpIfbwf2oOLh6dFbdvfmMVL1oT6XVcnfGeJMPx2WV
	 WXNGTe1tSixGuMS0ZoqEUmcMTdaNE19k0/7HXqCiQdNhfN0Me0JmUPTl7w8esXHKeOJk2
	 UVuCLpGRfUlJv24JRUhP8hIdWbUyLyfukcxN6Phn2meViH/kY2S5As45SHgxrvXY4xoc2
	 qWuc9Va5piLEeY53AsANc9UCjV8WFDUOqM8MLnfaqHie6Gr1mKB+sej5XX7sgJc9emIrd
	 VVTll5aUD8xBUYTwmzDWe4lSTe9pvehzNB6WctMqtXf4YFxtz2ybUhZjJsGnEapCBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
	b=S4jSbv49DtKcCq0WlFUXzfTjEQlGiuNIkj+x8DJS/b3ikklesbC9RoHf5g/bO56xaIJX
	 agNer3O+ZErk3PiAtbxrSbirpImUf4s4Az9Uup86a6vdoFUJCr7qKQQxh1hpIrqvDidUQ
	 jB/c2bFzSzb5KyqrOi16GCCYW63br4iE7iu8FMYZzzrstGHfMe76PxMwqePI8SP8uR98x
	 IjlbzihySdOpgx7nT217rHbufo4dWnQE8bWgjbRUhPkDhfKx5n8z2sqXLYZrH0MpIlmPa
	 YJd7sDdKksC8HBKHazsoKyDQNzbrhlvJmE/Teo9COePxHar1kE0R3xFMqmlJR/TnLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EcCsxFGn;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CBE606A323
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 16:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CBE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EcCsxFGn
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so3919667a91.3
        for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 08:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795969135; x=1796573935; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=EcCsxFGnuaqzPSbUTTicU6gSQ6pEaWcq7KpBus1U/Ep3Y3s9Oxmle3vZ8LGynNH4NK
         Cq3IYQiAfQQ+Pv7KcDSq0wvcxImzcIRm54YsnhMBZAXw49KgDzAysUUs3zJtOxrzMJpV
         jXrYQN21I5X4xl6Qg71ykHdrJdzy8L7qcHXI/e813vgUEU/btdHG0HgL4vZPM+Ljrrt2
         inVDiCOeHCofHjzMzXj09OhsZauNlbwmYvDkLxnz30iWhIzq7XZgIEx5iIc5lhqei3qd
         g71vdb2u6AG6qFXWDSfGPAO7dPhYCRF2cAf195RFzuQ9+c01VSWx0E3Dyf/X5mgzRvVB
         Fq8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969135; x=1796573935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEKrT5h9VYR5pGbJG96BoP+04UbdElIDp4sdY5/XPBI=;
        b=cCFnLc72KZl7qwJhC5O9yHc+IeirR1TQNOFoVzMlXEdmCdDgDNyjgnehqAsoBHUPMM
         vURZ0GiyFLESSLTipVj8Ue+wP+zihTpbY1t+dnG7rJ2NwgmO9Z/vJhxiigEzRdSSiaGp
         6rHXLcql7dMHVGsk6bvL5cKqK79A3Wf0zTk9Rl1Nv7ZWwP/OSZenX80nixQfnHHhYBdV
         ddSPV2b9IJLIQoKIJWyvuzYoAIxbvaFbbeNqQ8ROVUu9LYae2ziPEGZIOTtq0vy8SZWb
         Pl9WcDT8sRNdOv6+YPEtxy9btDgRyzXmDQ15m7NDHzBjKqffTWl+D7p1Z4cuxiB5Lr0W
         J/8A==
X-Forwarded-Encrypted: i=1; AL+hErFTNBqj0kpIWGcwQNx7T0x+DOboEiurQJHfpEixcClxRXtu877NO67whSrPIXLm+iQsw0FauA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+G2JMmZUu6jJnM4uTsOSf/SCLKnFSV3H9xgQ6hPeSF5Rds93Qb
	/1JDv8zhKUVaOyZF7dpphN8BfBcr0Gguv/Q6acrZ94wcvujTPn1wMiOLGGu6He0SgnxsQ3X1KSG
	IohJ+MZOuYXouL5rJce3D97QGFbTar+TUWwd5rEnIu4LEj5K3eXGP
X-Gm-Gg: AZFdTZcOkW65yaqeEjpi5oMEDJmet1WY2yXhTLp+LCoCE/g4oVm1BiZDL2jNrYA6Izs
	UloLVsGvTLct1QkGkugaFLfNPDCgI0NEFFEm7F+oFiqblfVWjfAPLix2cWiZBINrdNdPzoXPnBG
	9yF02Y/m8s05QrVmtkm7RCazTXpuJdCjOrspA7TWrIs9KdlRK7ZB3dbcIQe89lZMyog0Vj217d8
	y8Ux2YeCAUdYCAxKdlZkVdj/Oio4Qoln3/wl5sBAqDyOir9DM6oZMkujGjCspPPxy55cWN9y9rm
	oT6vVLvaGkrLvBNPEv0kuvhsvTYyKwK/uuAZbA8OZG1y84Ndilq1OkSgoEJMQMat0OfiPfBf2Q4
	Mn3H3sPkQ56IOepULaAhTdZucioI=
X-Received: by 2002:a17:90b:1e4f:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b535eb5fadmr8790749a91.27.1795969134747;
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm19848386a91.8.2026.11.29.08.18.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:18:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Tereshchenko <opensource@andrii.net>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: iptfs: free the first skb on checksum error
Date: Sun, 29 Nov 2026 09:18:52 -0700
Message-ID: <3cb0955a-5a30-4c85-b032-c9a829131406@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

iptfs_first_skb() returns a skb_checksum_help() error without freeing
the dequeued skb, and its caller moves on: the skb leaks, with its dst
and socket reference. Commit 8579d342ea2b ("xfrm: iptfs: add
fragmenting of larger than MTU user packets") moved this check out of
iptfs_output_queued() and dropped its kfree_skb().

Free it and count the error, as the other error paths do.

The patch was written with an AI coding assistant and reviewed by the
submitter.

Fixes: 8579d342ea2b ("xfrm: iptfs: add fragmenting of larger than MTU user packets")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent. Validated with fault injection:
failslab failing allocations under skb_checksum_help() while TCP
sendfile() traffic crosses an IP-TFS tunnel. Tested the same way with
kmemleak: the skbs leak without this patch (3 boots) and nothing leaks
with it (2 boots, KASAN, panic_on_warn=1). A selftest doing this is
available; it needs kmemleak and failslab, so I left it out.

 net/xfrm/xfrm_iptfs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a18296..24f2f25ec4fdc 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2132,8 +2132,11 @@ static int iptfs_first_skb(struct sk_buff **skbp, struct xfrm_iptfs_data *xtfs,
 	/* The opportunity for HW offload has ended */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = skb_checksum_help(skb);
-		if (err)
+		if (err) {
+			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
 			return err;
+		}
 	}
 
 	/* We've split gso up before queuing */

base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

