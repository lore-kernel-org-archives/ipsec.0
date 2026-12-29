Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528825;
	b=b1oLFYvNOWWdU6/eutPmy1A1SRG9oKHZgdzLp9Q46r+80rjSwf/weXcjT1BaLG1+HQvf
	 uUSkX+g9/+L3PDu8AIu6uv438OizmUGQmWma+55uy4ta2hgxAyEwvMNGWHRtmYaEYvzi3
	 03VZZlR3eSAV0JR8PRyfYhIWK9kYQ4Du2Fi3O/5JL7gFIwoDVuP6OurlscmfmZgMEWaRo
	 WbgxwpYnQHu1VcmZgmOaUf8UqNMHIkJDFBvpN4BPMbhpDpmKWueqJ+zatxiewNjalbSmy
	 QfuURjoJ9McXT0o7tyhlHzxJf51W6yCeiVuV4mRNRZ5emuX0ftKsZlnyoYGqlh8VFwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
	b=26PI+igH57MenKb6byBxXLw4oWFRaKjVMsdStf1L+4SD8WncPku2vNXMSl5Iz/HSnRdh
	 +NuPnq76t4AH1VGoNUpoeu2WSW4e0hBqCl50I3AqjABBrHgdctzUkggYFqq4UerpdFlPQ
	 FAFaw1TSx6XV4V9iSn2RxHPvHRWoNBGvMaaLnXmeGACiA0VTUS54TpKMDiHViRrGzfoIf
	 rRD+AUNIRxyFfy4fHFv1FRwlCpLv/9CP8FQmKc1jVyiKh+I9ZviesWHzyQyf8hF2uFp5m
	 xkSec87N25SukWRt8y3RkkgGYVCwq8Xgs7vwiFFGKYYTNp4F7ov5XgN4/ip5mdrA1wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojoU8V6b;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305DC606A31F
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojoU8V6b
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso2050171a91.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528824; x=1799133624; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=ojoU8V6bAqC3vD2rhuk9F7WA56dxrltbI934h7A9GeMbcN41JFsAy/l1a4lIwsmzGR
         HcIDtBti9qXylPCB59m98Du0BXok6RGMzPX2atoD/KoXl48HiT3tiPOOjRxKOJWqfbXF
         0F7JbaTLe+GbeZhFvGkeAsQkhuo9BzYLmzO9IB77L8X6BPNCXy20SXVwK69XTBNrYoTG
         BnW7bYEXNH5bjK3j1LzQGzeTcoOzei1le/jIMFvCjHLT/p5SmNtAAlVdeklu7F5KMpa5
         72qF4/zmgA6trwU+FiIbeD92FTL1FN9t0BV76aVvf9HKAmUIPTiDDksPSqnC3sbqg/2S
         LZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528824; x=1799133624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=L2Fn7zyVXUio/khb3MdF41v12ejKeqKNioYRu/UMO0LB/6+zE5X+L7zM76RsKJjYci
         OfGi4EjNDxGEYz2Q5rUGSCC5ZdA69Z9m9awjH7K4vO+XATiSY/Cm4K2egwFVUSkEdTLz
         P2/JUgoXy5o+VE4x/w+My7IeozDqbq7sI7zeZ3dg2mpBBNJ//sTzD3qoIm4KQJqvqDtA
         RWWP0BSv47hHY9tY4120pGyuJZCS+wATIQ6WRKVofIoznf0u2VTy0AdPU6nuOfoGXx6q
         BpNzcdLcY8iLsLT4Js2rW/mFny3RhM6hF+gTW+/KGZ0i1HoJHV3d7HYlLLPHXCSmk+nk
         Mfxw==
X-Forwarded-Encrypted: i=1; AL+hErHZoKL94eba/GxHfg/OXjFVHc5Svio9sImkdIyeF3Twv/SCeFWcYioQOk8NgNbiehjpg9kvvQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYpEcsgSTBUCupb1m8l9QNlFtSBoz7V8ub/Dus6YbGR4AyQznz
	tFzN6Uxp8GPrAWzV4iSeJzmjSDLQgjHkREAsgk3wH1dV4EOSjFJgdKNN
X-Gm-Gg: AZFdTZcqVYH3ywRkLROsqxaT428g+C3Q8QKsdX8kIRO3vX+XGM9XmXmzKJaq21mXxaz
	VHvOD6E9eYSIaCYDuh/hHPwvyB9AefW/fHFvSQizuzFRHU2zRmACrLCMWhqTPjcaNJjavAiShXY
	1xQXTKnpn5Lb+scZwY3xqtPj3NS7PntL3b2u/HEzWMJzXl2rUgYD4L1YnEl/E0ZmoxWriXWMijC
	pVbvLeWc8hF8zAx/xJZL2STFgihH3vkJoeQaCTy1bqeyH5gmr+VHfbkL1CJP8zUz/7pTpMC72Sp
	/Ou8i2RdOYG6wKddrU7FDH37jzOCVKoPP7+W3WNNsE2EWi23bapyzJoy0+bplnb0XTkhhf9u7+l
	SaBYGYsunQHSGYaZYvQ79ApRqq9Y2cboDHoPdqq2+OYJFLedy4UsvXcR5pXBtJeNOZwGI/pW0n1
	Jw1fJcqGSwVEDy8IYD1BgP3d/IEsc0tQ6AeDKaQQnyt50rcKbXKkb3zn3M2jIDDnnnpKIbnKMKc
	ObJELSvboa4bgSFANuFaAakqAzAKY1mGUi/bfgyf1nl3F+aI57ofZ+1GiKKgyQotZ7uR200I98J
	ByjNvWINZCzi7PyEpijFHibJIgFFIx7QzwwI4JRPT9YAqVC0SNBmjMbVy5Tjzdc6Bg==
X-Received: by 2002:a17:90b:4490:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3bbbb451434mr19067110a91.13.1798528824500;
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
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
Subject: [PATCH ipsec 1/5] xfrm: iptfs: drop the input device of queued packets
Date: Tue, 29 Dec 2026 16:20:09 +0900
Message-ID: <20261229072014.142-2-sbfmt06@gmail.com>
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

iptfs_output_collect() queues packets for the delay timer. skb->dev is
still the device that the packet came from, and nothing holds it. If the
device is deleted before the timer sends the packet, ip_output() passes the
freed net_device to the POSTROUTING hooks as the input device. NFQUEUE even
takes a reference to it:

  BUG: KASAN: use-after-free in nf_queue_entry_get_refs+0x1c2/0x540
  Write of size 4 at addr ff1100000783c5a8 by task swapper/1/0
   nf_queue_entry_get_refs+0x1c2/0x540
   nf_queue+0x673/0x17d0
   nf_hook_slow+0x134/0x1d0
   ip_output+0x1f6/0x280
   xfrm_output_resume+0x1d0d/0x5b40
   iptfs_delay_timer+0x11d7/0x29d0
   __hrtimer_run_queues+0x23e/0x540

With CONFIG_PCPU_DEV_REFCNT, this increments a per-CPU counter through a
pointer from the freed memory. An unprivileged user can do this in a user
and network namespace.

Clear skb->dev when the packet is queued. Data from packets of several
devices can end up in one IPTFS packet, so it has no meaningful input
device. IPTFS packets no longer match "iifname" in POSTROUTING.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..58bcab8104a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1929,6 +1929,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 			continue;
 		}
 
+		/* The device that the packet came from can go away while the
+		 * packet is queued. An IPTFS packet can have data from several
+		 * inner packets, so it does not have an input device.
+		 */
+		skb->dev = NULL;
+
 		/* Enqueue to send in tunnel */
 		ok = iptfs_enqueue(xtfs, skb);
 		if (!ok)
-- 
2.43.0

