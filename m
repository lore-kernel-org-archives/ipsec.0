Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429038;
	b=cQK+q6QlKuUgAUPSF6VRZkHrFoZHgRKFAaXSjLWXe7TMvpFfU0rOL4ead02hlok9Oghc
	 /hTmW0MqTtMOaAMg9Kj9fElX9xbpDouhCLfnfEUvf7AYWjSitgNS1QEf2z9rbM3r//Hiv
	 8kQEDRR5YHYdi/YwjCrJE1nxs8E1CzzCyOWypzJKZFLA/pQltE1kNf2eN372QSwuNBN55
	 8DWZL287OnxavasBqqnYryIR2AzY5i9jiwsaSHpN/rLN69+kNbu1rk0i2lPIV5PpkriGj
	 7ZWKhGQsHt/vht87GX5nM8t6aMd7ttw3Ho9Fue04PhVkfhGevrnhMy+4RsVm1kQIJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
	b=ALdWEny0Si7qq8Z5O0nut1bESAr6dtTUASGvIUqf5xqlynLjqMFisG6HDyIVQMJzfK6v
	 uzNmVmEDmG7eBvnHXY1xlU8WvZrNI4i7kDbpX1G3oSAOPpIWccw5skFMgK7JbSU0L/LIS
	 17CMIq3ubRXaH4wd0ODgLzVPwgeay/Vt+ZWpn6P1bPgds0I2O9jLl0cLcjExziQxcbScl
	 eca1Ja44cYI6s2e9gQsW/pEQmA5dgx/kj4lgFhNOSauKI/+iqsyA+yuXRDkgxCWf5Yohy
	 GIYXNryxq0H/BTVO/9js6jL1wM8DRZQn07NJUyUnU4kJJVxJ1T9SeTN3GgdbZ2azTzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbC8ErIZ;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBC5606A320
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CBC5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbC8ErIZ
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-38754910f39so180015eec.1
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429037; x=1798033837; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
        b=BbC8ErIZ1OsE7D6TNNRR+jFTno8jNn51yRAP2jHC5alcMFIWCtw2UNrqruXSJ1CmfD
         Mpc5SDFtmTBuwR05n5+O89rCUkV6WNhsrA2oQKs9xyvlTA/5Yzo3m28HgFjt5DU5mdyr
         s8QfOBgyrTe2FqwREH8sm6Ajeh0okG7/GBBXQtK+vQg08KIMp3apBmtc8QoXErXczVLM
         zysYz4Xcxc60mCe8xG18WsLAoPAGEdLlijBS3wu0iNa2WqVqlVhLTW1rTdUKjdJdjQE+
         EcKntRqnBz3SCDCHdLEuUeC8CkRKbiRR65NYh9mptQ68FQ8C19GDq8e+oZ/RZh9KDHXB
         47WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429037; x=1798033837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fFRyQSKgMKmqcJp4d/Fq/8s/o1EntY1Bxq0XNAvvJgI=;
        b=FV4SsIvRHajUPBtQtZHA22V+7aJBfHU1Ft+uKL1lEdv+tVmasIkVgutfcy/oZyFnce
         VnULeztfVcId6NUcrlh0K0G2++8h+IGZDlp8BUwYQujUkXz/EFRoq8KUX0k3CTF2WaWl
         qGukCqvMmE/0cH/HygCzAR1elkclMXkL5vABpAhuY0iHfEr4zKXQoJ9aTmSsxX4vj4Nz
         sfEYvKoKOZ0OfB1sjX0f3xiOEWfvm9owxrL5R5D7ScElrMTIFaNGMnlQJgy70VxPYftX
         Pr05Lt7tj6dSJ8aWF2Qon/8kmeSHvhdFQGztfpp/SWl5WMtDozQbO7MWfewJjOblGFJU
         WrQQ==
X-Forwarded-Encrypted: i=1; AL+hErG6dM+4nVU4RzhyQ+gjroq2HNEs19UokToQartlfrGGomDrOQFbaEiD9IQxI3rTBCWiBAjTRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGW6GWlLsXNC6U38JbdC/LgJpC/kUDY3EUzslI4Wor306bphdBN
	kdKLw/9lZ3WnukUd76Yz10WPiOdadCd02vqUdcQWdQy30rMCE8sRDkB4
X-Gm-Gg: AZFdTZevsk/akAykI4ihzwCQIFk7xdOCFosGjSQh+iF4d/88S2cgRhfT4C55Bo5arFp
	rY360SWAYQszZlzaNzjT/g7CJdIQ/dyaZoizO7IjCfPTCRMe26Vif2C/u0gcrQooSAZl7krQXVw
	lj2SLvePDoQSfsrA7ztGmrXWuVa5EVgH//bQipiZbYszqXUmRc4TUgpisvLkNNBJ4OLnM6zD9lW
	9NnhIwSTOJBYLqJUo8TdXEQmAhROqLVmKWtm0kGI+MIXXoFs7V1+eDddBlMjxCgcUo7mg2k44hY
	D3K5wZYrovzMnTtLMHqZPHnnXFi7+ynhxORgykd7/KPMqwa3cAWYObc8o7a769VyRtFFcDMv61w
	+1UB9Pr27XdiMaCsZl4pSWsBZf6DXGwDvAW/BVX29bJtqDo/urnNpGp1DiFNo9+1udPcymaD/2l
	TDqMswUHTSZX+HmYZ3DHqp2osqdek7hopBzKE8tVqqq8Q8h9Zd/CxlAEGChWL4DAU6i7T5HsK8q
	B+rlSOTQjlHrBBlAiRuFBTEVGHAI9yNbgXtzOoq29JCygV3JfucNlksQE5beW0m2R+UYDOtPSbB
	r0sjrroXMrBNFvn2SGep1Y9/y3XrkOcEYcVuJ1hs4mELlYMz0FCIBA==
X-Received: by 2002:a05:693c:8801:10b0:386:b429:fe0 with SMTP id 5a478bee46e88-38a57663656mr2033017eec.16.1797429036478;
        Wed, 16 Dec 2026 05:50:36 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:36 -0800 (PST)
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
Subject: [PATCH net v3 3/5] ipv6: route: protect confirm_neigh device access
Date: Wed, 16 Dec 2026 21:50:15 +0800
Message-ID: <20261216135017.742-4-n0ps1edzz@gmail.com>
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

Route teardown can replace dst->dev and release the old net_device while
ip6_confirm_neigh() is checking its flags or confirming a neighbour.  Use
dst_dev_rcu() and cover every device access with an RCU read-side critical
section.

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/cover.1795754281.git.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73e..8e1d155 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -257,16 +257,20 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
 {
 	const struct rt6_info *rt = dst_rt6_info(dst);
-	struct net_device *dev = dst_dev(dst);
+	struct net_device *dev;
 
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst);
 	daddr = choose_neigh_daddr(rt6_nexthop(rt, &in6addr_any), NULL, daddr);
 	if (!daddr)
-		return;
+		goto out;
 	if (dev->flags & (IFF_NOARP | IFF_LOOPBACK))
-		return;
+		goto out;
 	if (ipv6_addr_is_multicast((const struct in6_addr *)daddr))
-		return;
+		goto out;
 	__ipv6_confirm_neigh(dev, daddr);
+out:
+	rcu_read_unlock();
 }
 
 static struct dst_ops ip6_dst_ops_template = {
-- 
2.56.1.windows.1

