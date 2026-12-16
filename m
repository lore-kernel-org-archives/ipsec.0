Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429042;
	b=cfGvVfWQXGXt/F7pZeUMeyhWH7uF58pd0UwI9yo0exYIzHkUOGNE5DmRe3ZAQ/wbuxjW
	 A6jAPLwvSDN8F3IlPq5h61ZgNRulh8x9mUEOMmf+qJXO+cmgCw4N5tCrICC9/JoBhd6Da
	 pr20n3kqDqJrjKGZFe3jhHyFni9sMob2JJJkKfM/ny+Zrh7LF2FyEAp7xTuSp7CzUGddh
	 XANh+/AkCJVeqWNWIyTO0m8z7GwURyCHedkmNXnl3Zm63g+JR24JwdH2AyyDyn8C6Kxzq
	 uFobpGmFY3tgPpc1TnI/bT7/TZfxkG0WqRHSepJsq7V6PN1PNdBC9k+XRvWdh4Jra5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
	b=zAWpkycfoGSld4z7XfEtaVGnSPdmFNnnRvuZ+oWiTLj38KwEBCpgFu3WOA/e6mCrTLIP
	 hdfW/MTVD5Q+Lf4m9UAdVnv9QmrN0MeL+ublSZAAPgQNjy1pTwHqaWUUDks1pNMeAGlwu
	 zXwWj9NKSlMGF7zHEcCIosQKuMuB+wJg+JfOhWahP7cuK+AokFnVAVQr5aeXIPzlqWU20
	 JPgtY/8aPY1eg9tc3IrGuwr51mvOKV+X9XL1fEAopJzUr6klSRPVK+DTFSgGKtmQXNjGz
	 0SlfLDAchvZD+f97VD7be/iJ+wM3rHIzvtDP8utGEaUw76AyJ7ChgmEnJePtD+tyEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a/DxkziG";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B37C606A31D
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B37C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/DxkziG
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so443366eec.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429041; x=1798033841; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
        b=a/DxkziGT0xtoNStRSHex2hHQgN1xUmU3we4f9XUvFlSayhpt1jvRRzulNfl3W1NAM
         Ukg7mT+qSpENjWgqqM6TSP63ns37V6d73oBJuN2SM261HtY5s773yWPupGCgBvyApBgv
         ZgWbU9lNnGozu6zNJYAxN1LzmwhlnppB5asg8KVepsK4Jjslz4m21VCwipSBWpLvMX8S
         CL4nyqLFnsQpTWgvQjUJZeaev/KnJHXaYuflY8m1vJYPP619vGbtoT3u1O3LIRenCJIZ
         97hmm9FYDv1QoveBtuosi9vAtb+SqI2iou25v3mJeiabtwkhkEhknM/c2o50gY91ainF
         lUJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429041; x=1798033841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
        b=qWJV4Rl5R8atgnlK705B2ekigR4SNIkhqBDi3xb+Reh+bP0p3K/S+OA2wziA7Nh5bu
         KRAPZVjrtYwbJ02yidbdJKzJI/HoUaq9WtyI7EYcbMIEWOEzKDX0+c7reIjvqpYh+Yn/
         Cz+5vbCbRnGtUlD6sMUniuwfNNoFF4uOpvxJpeKFuBeOZr3qauRSJBZcaoR3ZH0H+e8i
         rHxI4mtOSTDNKA/mtTQ1itDoztK5UjbTtyNe8XlZWm+eBSal1zIkI3hRWZOiVSUqAhoq
         j8hCNuE/1CNxaRHtsRd+g+Hq6fSuEY9GqhHg4prdxEtCVraQK+W19BAWLtIX1mUTSHJA
         dY3w==
X-Forwarded-Encrypted: i=1; AL+hErFEUkTJcKR6epYhX15KSTfcZ/OPUfbrSxgLX2l+m1XqrSMxAEOrP6jEMVsZ13xzKIRpItGsaQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKm/xMJeR8N9saH3lz4RoaPJmRvB1Qp7MwjpC15T14BOjdsnIB
	wRiiuhHcXmDBsgBr0/RXYta1o6+RDy62Nusw2GSfuI1oi5nMX4TT654i
X-Gm-Gg: AZFdTZcwO642LakzscZHlORb7OB0k7f2+SD8OX9496Rw+kD0uHa2lg8W06Y1Tz3Mc8y
	0Z0cUV+sYrox5RaH1EuZyT1UW/MVbpv9L24280nuIBP1zsjMGl0OQPxnYZD9j65yr4nZlqEMN/d
	9Hjl+GuaxfLpb1yLEd0pQb8jKhA9MY/965zA3Wi+XPxYeAKJnutLBct0i03lokCyrNMjb4X1oyq
	ryW17TpTkKzh15nTwmku5NOe9PXAsJ92WcIJWdy2ZCZVpSktCZTKy3AK4SacxvPoqG0C9w+P+gw
	0igRozjganJLZVMiLj7FLMzjAyWNS5akfrzLWT5V+KZwxxIHylW5yYdm6Z9VLXMY/wCjpTeZd7V
	FL+esKXHlEGyOBRawk8lue/GvNnezwg21O0Lmq4ywSIGrmiM1nzJsD772V0scZEmv3IxC5DNvoT
	sc56CM3IfEvzEoKz/GV1GxiSWPzw89bvMzhb0NKD5g+Bgodg1SAleD1Nh4BjAuVyKE9lMu3vi08
	HetJzMAo//WqenFF77YIRR6BRKLjajAmgiNcQKOlF3UZTIZpAcoSqZ6eiN6CLrfHqL80xn83sru
	mPVyaY1CbgH2fV1D3Bh/cMQOHCClCF3TCyNgWgmVu5ig6XhEDcX0hQ==
X-Received: by 2002:a05:7300:b50d:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a542d910dmr3890751eec.17.1797429040615;
        Wed, 16 Dec 2026 05:50:40 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:40 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 4/5] ipv6: route: protect neighbour lookup device access
Date: Wed, 16 Dec 2026 21:50:16 +0800
Message-ID: <20261216135017.742-5-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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

ip6_dst_neigh_lookup() passes dst->dev into the neighbour lookup without
an RCU read-side critical section.  Route teardown can replace that
pointer and release the old device concurrently.  Keep the lookup inside
RCU and use dst_dev_rcu().

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/cover.1795754281.git.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 8e1d155..6bbb647 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -249,9 +249,14 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
 					      const void *daddr)
 {
 	const struct rt6_info *rt = dst_rt6_info(dst);
+	struct neighbour *n;
+
+	rcu_read_lock();
+	n = __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
+				   dst_dev_rcu(dst), skb, daddr);
+	rcu_read_unlock();
 
-	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
-				      dst_dev(dst), skb, daddr);
+	return n;
 }
 
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
-- 
2.56.1.windows.1

