Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429033;
	b=aOc8cw1uJNJ80opHPN0+ZLzEb8FyO4OiulA/m0BXjFQnRdhpwYwxrhuoSuG0gAUs0iR8
	 E9rijq76m32SJI1+TTx2Bw58SU+MZ1IHLtzq9pojj1j/Euo2W2xZ8Ea7jTkMDJlgZtJcz
	 GyehKOEqrzz8poIH3pwzthDK7GnSOLq1U2M2cxeN27lB4fgzSlPkPt53ZsNUam113tqte
	 snSXE0ShtbWakYM7M2b6erpjSowkj2axkioffj3IJuK18Smre/OoW52UQ87C7O/fICwBq
	 c9f5JoP8RxNq38we5P9B+s0/xfnWRkMOSkf/FPjE0ZTrAfbFV6BeTL9iCq425dT6VVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
	b=h014cVy9XPYTxcVzKb+LQTmTDyjSujvURN5bPT+wqbtlVAQa0qOUHQqCgceWNu+RJxuA
	 G8zjvKcQRiph5hepoBZvHcT8ZngX4VVE5ix9/hM9T01KtNes0K5FVi+4/ChJH4YFkgnV2
	 YKqc/Y98lpQcT7bTTlrR1wx9jDtqSipjsP/gxVPxJH+z0PNFPXn6EwQUOlfpVKqAOyEJA
	 GoRb2XYZ6zxGrNyN7XJibB8Xp00GGk4UpMH5H8G6VymEOV+bV4l0gfJ9m121+lfJ2o3ug
	 WL87ymt7cg2BbaYMxLTvIN7C2DuCZhGguC8+KzQHNUGcKsRSQmgiEkCEpkLnPp+IwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZW4VKBN;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE04606A326
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE04606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZW4VKBN
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-38754910f39so180002eec.1
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429032; x=1798033832; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
        b=0ZW4VKBNFGvyYMDNc4ky/txcNTRRf8O9ynkeTs05DIwm1q0WTHiqKy+e3BcZWuepH3
         bEmc7ekLszAsFD/9UvJ2CemIaLwm4sDL4QS3kELWDusbmbdVlx9blUHzrZqXWavfzPeI
         q/wgwBQmwmneuQh7wPsXvGmM9rzeASA8wTjwCIVSrinm1fgT+pCHA8m+370JwP+i4a95
         j1Tv7R76Xu1GZM8DsDqdOyGFN+4KD7JqjsemtQBLA+dVcsWryuBapBuM81PCm+eQ6Zqh
         6zqfiWLQTk++F+2gmgAUsuggF8IYgNJqmNDC5qLVGOMETu4tYGImBrXanAMUCAD3bDD3
         JifQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429033; x=1798033833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXQtbyG3g54am+SQcQzHA8dSWIYlKfZMIRWbYy7uBZg=;
        b=l5Tv/SBpt0pIJs3DAeVAbPpGXsIX5jhr56ehQldzpiZCEg96W3BT3TkhECvvp0KgiV
         s9qlTEab08lDdZERa22MFOXIfnE4Ov/wprAh6ycxWhZOOi7pkw94CgQiwrJYWetSI1cU
         btKU8RNZU7vS7Ye7zgUg6Mh1PbbJpotOqkyk615ABsOPQrDnMey9HpTVLK5TkzD/aS1Y
         yBtGHQZFtSm47dhLH44k+qb/jqup4q4a7rgaHL0bFCzBH8n+Aq5HGEB6VlFU7RufOXhH
         daorjDjVC+hbvLH2QjYNKeElkR/Qn2UDJS4wC9u+obP8/CW7vrBGI/we0BEE2zVHIRum
         zZvQ==
X-Forwarded-Encrypted: i=1; AL+hErEKLoehi2M7EPn/YRN1kwyjGtdA2WI4TBCQy4XKOr72txkIJfRnFBPRRdsOiCa0iCP+qNf5uA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhs84ih9rCWZi1WFXaCZCNjMefA/HqYTYHey34/It6akICS7Ft
	xjvZTfoWUWki9Luso08pKnTICkkDsbxmrcTrfDTdG30+liuGlCo3HiXM
X-Gm-Gg: AZFdTZdeFrVBd1AbMdOrl9M6jnVgu9U8lcsB6pYai/cdEVxvtwMtpmhWrDcub6jqtHn
	4UrwW4tdgnseT3CJe8HBoNba4EFjNuUc757iqdnwqMQpGMadCQvqq25aHVZXhVzqByprTBcKNzG
	BFTGsb/fzSeANN5haZXSHrn3iiQk6mGEy8fj0u1L/vlYQ98XjI8CIlPEkwRQ/SsvNyZJnAuKImT
	iQIIfW11ngNSBfwQT3AXSWeA3Y3I6oQwr1YalAt5xFKB8SSq8kmNHfp7hrHPWLnOpeEFXLpSqJW
	CYy7tnQ0SYcL/w71Aod4+UmyTBDWNOcSSlsnyY6SIazO0iQriaaGXtFK3UtlCkcEQg4Nme8ilY1
	E0oAftSq0xTcPzEOpeKlB3Kh0kAoZxjH4tXiQVJMJqDTTvbwdnO67i7wHUz0DVwxRiZJuYQn/AR
	FM6cj8GLzpyMcASOsbRvkcH9Bl7y4LIBQFjJ2CfP3bOuDKwoPzlUvjwYao5AyONh4U/v+BwjAt3
	E5WVrS6Z4pI4qtXW0mwpz2DVeaTL2Jx90OrNZXDbHh3OqvxZ/MsyI801v0Rf4U6GHvwWCAn9mBX
	RHH6N7ZEoizL2yI9wPeLyyWDwvSlGQSjRJscdBFlbolld330aGhuaw==
X-Received: by 2002:a05:693c:2296:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38a57661c32mr2906481eec.15.1797429032399;
        Wed, 16 Dec 2026 05:50:32 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:31 -0800 (PST)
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
Subject: [PATCH net v3 2/5] ipv4: route: protect confirm_neigh device access
Date: Wed, 16 Dec 2026 21:50:14 +0800
Message-ID: <20261216135017.742-3-n0ps1edzz@gmail.com>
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
ipv4_confirm_neigh() is using it.  Read the device through dst_dev_rcu()
and keep the RCU read-side critical section across all uses.

This pairs the reader with the late grace period in netdev_run_todo().

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/179584815806.3135.2658352587378278244@kernel.org/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv4/route.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242..5ceea01 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -441,19 +441,25 @@ static struct neighbour *ipv4_dst_neigh_lookup(const struct dst_entry *dst,
 static void ipv4_confirm_neigh(const struct dst_entry *dst, const void *daddr)
 {
 	const struct rtable *rt = container_of(dst, struct rtable, dst);
-	struct net_device *dev = dst_dev(dst);
+	struct net_device *dev;
 	const __be32 *pkey = daddr;
 
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst);
+
 	if (rt->rt_gw_family == AF_INET) {
 		pkey = (const __be32 *)&rt->rt_gw4;
 	} else if (IS_ENABLED(CONFIG_IPV6) && rt->rt_gw_family == AF_INET6) {
-		return __ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		__ipv6_confirm_neigh(dev, &rt->rt_gw6);
+		goto out;
 	} else if (!daddr ||
 		 (rt->rt_flags &
 		  (RTCF_MULTICAST | RTCF_BROADCAST | RTCF_LOCAL))) {
-		return;
+		goto out;
 	}
 	__ipv4_confirm_neigh(dev, *(__force u32 *)pkey);
+out:
+	rcu_read_unlock();
 }
 
 /* Hash tables of size 2048..262144 depending on RAM size.
-- 
2.56.1.windows.1

