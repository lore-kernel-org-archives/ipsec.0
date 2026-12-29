Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528832;
	b=l0LNxIDOo4FIqrZyQbZDcF5E2xIvjVx8PL49X/YmBN+qaCHf0UfSyZhl0urIcYsnZeAL
	 noulD0K0Uh2feNGz5UiL+2stJ9SulY6NbJhhoChITdQ1o8UkfEYUnKS/jRTsSbmq74Bsy
	 8pX5b8T506LbcR6pr1KLcZrvCz2gQ43qmdFodW3e5ya6k/NmXkUHjpjzUV6bKl0EM3Pat
	 8B9B/8miTlXiEuIMBDkdau3/HJBu8/+K8HdMaSJ//TADXEbQk4tTQ35ab1bevUICDWuj+
	 XGSSLORV2DDdGxzfu8+3jl45UvANjpvrVLwWIfL70aTKxsDi83RHZtz5oylPkyCKkmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
	b=q5UGFIuqwYnGsLJAxqe60AqlSrZuIVj3AQBIJsxL5nI4LVos+XguPxDXO8f91dB8iYbK
	 ALM4uknsFZf2CT7p+oojdCbiNQVkSaeide4iEr26m6i6880IOTh6WWmOS+9vRo2XGPsTX
	 IrIaL4GiDmxGyZiPG4Om23WKZZQ9Gi8kvmHl4ziezfPfjBhBzR8nQFNzJVsC6CXIEKxPp
	 jID5Tlrc8fJ3795BFjEQJL0lbq9Gyx+lUiqyeI0yu/2V6yl+/AslQAHVEX78bHYA+P7io
	 HAQ3PJaDGuX6cblaJoRdszazQFr0cZVuQ6Dl5wSLtxrBgRWDWJommhueuTG41aBM1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MbdtRiC/";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17285606A684
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17285606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdtRiC/
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so2722889a12.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528831; x=1799133631; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=MbdtRiC/kk/Y/h5A/5VRedsWD3GsgD2tHyZV7ZDQp6nq2yY+vrRc75LgAoJhAd3A2S
         aw6RdUWHDeZKSZKxdGEAhWoCbF7o/10KgKpbGGSk3NSFw/YeHU072aOs+32J2aqV2KdT
         9uURvV0RPIHgkx5H51Bdp9VptN9SWPpPZccISyRyhdW3Em/bhrAnnuwE9T7L3XIJ7uwk
         z3PZbzaWvJuS/pmEfQY2Ng9cdsHHPKe0JBQ5lBMhJM2XXg5pAQGGZP8KQlxyuJTu0r5e
         atiWPXHOtsUGn7GuJDHaMrOwyThoFXuFUNWMgvqyZ0xVZ9gOGRiZ+3835Vsa+hqTuQqj
         /TgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528831; x=1799133631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=IEuVG5ccJbZcjEOAwEUttvhBqqfKw3ft0YMGuYnJE1DQV20fHU6Fe6/1duB+LLByJc
         62W3PZL/i7NWht5hKhf1fAPJWRu+h2SX/TigdEeqMdQyCPxEm03B79tu9tiGRzK3dj8E
         YHq4gVwZNzezvod5jzFmwZuFaRMNLQtyf98U6tfEOUPASM/pkJRi7iOVYQJIgaf1+KGq
         OzLBxNQX7qfGXDGKPorSERA/g2Pvx6yAH8y/RkXkCZH8cQ2AohDk7kSKc/n2Oq132h/h
         vUOH0Z3j8/dGfXYTaqXaRB5+oTy1IX1rsLAytf2syv4qfeIsGQYILKquj+806Hsx+o6I
         DGzQ==
X-Forwarded-Encrypted: i=1; AL+hErF5GBC1XVR1pKHviexQ/0kFiNU9YnrbRLh6awiIW5r31X6btulKJyPJntQrx57bmEMn+pOqzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHsboB6t6sTM7tYdVDzYaGUoGfhHxwZL60cPY91E4YC9XAWXm3u
	qAL5WKdJvF8hggx2DSzbklIPdkk9Jx0MnvzFWdtyfg++pkOvU0dy9c09
X-Gm-Gg: AZFdTZd1Tpx9D24knuBhkJToQ+dmes1xxTaSzrFD/WFEV+9a+XgiEXhNGdwfQant0OF
	km1IbvUKKFZToa1vS7RG5tscLAfrfaCZygvCqYA3w++acnNYvsoQzWNSpVhuXQyT4dQ4Szoaz9X
	0FWRvVHsSuDRMwhEfb0p48hNzAE+rGkMRVWoSacambKecS+U5qEfDS/UpbcgN1V/ZC7ESn9otln
	voALuPWr3KpgQ8k4+GuxzQsnBCs+Yds+WN9y47eKBGlwf6xmvg9CL7snQhUnWuQgJtlt+1xaJ7r
	zu0Sr8K7C4LAWG4H+UkvxxdDYx6H5S54KHpo0RmZK8W5u7mClIa2soTPUof8/PgANGnC40UUN0F
	dVkcwp1fR/DiIwf52uExeav2aMMBB9Bsfi91WyqFYUCfiLObZYfG2SW7CaRbzVwmHOCsjGRXM6h
	agZ4DNWUoqHwBJXL3qV5IgSxViT4X4hqEYC6MyFpejsyMIEeRWw2NUQX1Fbb4K3msXag3Q96wsf
	NZSNYnHEkZOwiaFcdxcBsU4ZDs/wnhiGFfKOrajClw2YP3ggOtr2CAapMJ+fdUj4/Qo6lPA0YIA
	NLTqQkWyxxXNP2X4kNNUIRpHeNU3Q1KA6wSEjUrXgfDssqtc/pQ5ttgGl1Yw9W3aUA==
X-Received: by 2002:a17:90b:2644:b0:3bb:72f7:ed4a with SMTP id 98e67ed59e1d1-3bbbaed24e9mr14297678a91.6.1798528831385;
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH ipsec 3/5] xfrm: don't receive IPTFS packets through a VTI tunnel
Date: Tue, 29 Dec 2026 16:20:11 +0900
Message-ID: <20261229072014.142-4-sbfmt06@gmail.com>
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

VTI input stores a plain pointer to its tunnel in skb->cb and calls
xfrm_input(), which gives the packet back to vti_rcv_cb(). This is only
safe if the packet does not wait in between. IPTFS keeps packets in its
reorder window until the missing ones arrive or the drop timer fires. If
the VTI device is deleted meanwhile, vti_rcv_cb() uses the freed tunnel:

  BUG: KASAN: slab-use-after-free in vti_rcv_cb+0x5f2/0x6a0
  Read of size 8 at addr ff110000079b49d8 by task vti-stale/82
   vti_rcv_cb+0x5f2/0x6a0
   xfrm4_rcv_cb+0x8c/0xd0
   xfrm_rcv_cb+0xa4/0x100
   xfrm_input+0x121c/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20

An unprivileged user can do this in a user and network namespace. It takes
three packets, and the timer is configurable, so there is no race to win.

VTI does not support IPTFS: vti_xmit() only accepts states in tunnel mode,
and inner packets that IPTFS copies to a new skb never reach the VTI device
on input. So reject IPTFS states on input as well.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. IPv6 was not tested.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 include/net/xfrm.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1c..571907e7d51 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -2322,7 +2322,12 @@ static inline int xfrm_tunnel_check(struct sk_buff *skb, struct xfrm_state *x,
 			tunnel = true;
 		break;
 	}
-	if (tunnel && !(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+	if (!tunnel)
+		return 0;
+	if (!(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+		return -EINVAL;
+	/* IPTFS queues packets, the tunnel may be gone afterwards */
+	if (x->props.mode == XFRM_MODE_IPTFS)
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

