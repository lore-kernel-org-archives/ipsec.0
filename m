Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899267;
	b=ZT2q4++RCrJRY56YoZtmJT+drZKUUDskL3UUxTKnV4s+Ywx7t9pCR5n+QxKEOSvadTc1
	 VuixGD6BL63eeyYW7h3UJ0UGmSjcn/na9NOB8x/iTkBM+WqsbK/gaYFv0TX7ONG1R7d4p
	 Ev7696nmlz87nS8NUKEop+n9OFwBf5eUQ8mGiOyMWd0JS112YeuFTNgY3xRVGQAPknTu5
	 UvP5GgkOTpbNjtKP3PbqelCDZ70FFpPE/QaEdM0iVyMgyVWP7UwEQ4ExLMf60BrUNJ1MQ
	 7p529T/gOoLnFJiKi0ZK4Q1Z9k2PHgU4+UhA94+K+JH8MxgllTyM9HgGUxA2Jk6WCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
	b=MSTBr0mmjfppD6zH7KRjbWNqu7zvit3njG2T8AbW4veZV1Ft3KpYLJKM+/sM8DPP2XVk
	 Z6gIyiCJkCtqJbtz+m/emLa+v5pw19H/D4uQutMsQFdhooePbzuWlyoaNCbZXmUByfowI
	 mOW9fb0IIHQT7vvty56ZX3mpV7pejKSRt6mbd84w/98Gw6HW3EsEH+t8BnwTbT7ZdxJ1l
	 eQeCQuH/b1fRVSvweb3PIh2tg1y2xWIPhTbRP2eegz2U+71tzr7ZPvilHF0sfkUoiu4/H
	 5t//I0DI4Acv8MN6dqFRfZyuQUHDJ4JY7TPSBEppMhwKKdjeRAuhfB51ccPsbi8YsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxnx9HiZ;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D844606A31F
	for <ipsec@lists.linux.dev>; Sat,  2 Jan 2027 14:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D844606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxnx9HiZ
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so2087149a91.0
        for <ipsec@lists.linux.dev>; Sat, 02 Jan 2027 06:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899265; x=1799504065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
        b=fxnx9HiZcutF9fALXuOwwye6KIe3KgbVvBcOn/VJsdSbs7Op9DkcnSOh50LQP6b1ET
         dLou2mIf4nWJXg1Mcm99cA5sr9fzdWhss4eqbNl+tNtEkc1RW5yHEh32jqguAjReMDi6
         xLlb+LI8YcTrw7Y3VZ0Uhr3QTRP56XqLxfd/Mgz9qo2RH7OSDl5hEIgR2smTKbU/sc6F
         NFtndsH/uZ916LyaymoOpN18OilJBV7ABkGFokO+PSUc9oB+VOPvGpHBypD33rTSa5qK
         xQYGYFpcErrAdAfGsyfDQzQQD+8rDAy3Zy65GxAElPInhgG+ODZaFs6Y0VZ76s0KjoJf
         dpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899265; x=1799504065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
        b=ZvuQc2tBtBubOGQmhvVEJejMRBPpdZenfAU7D+vOZ+EwLtikVrtokIk4H8qtbiZOOQ
         giz7uxWwXOh2Y0gzo3R4bJB4CrP9/R682iLUssGYgCDxCzPW1VHxsjQeqUsBLF6ic+vx
         ZGTG/2o44nHuFbMlJmDS1xj1MYmg+ZfijupVOklXouXIcCJM9aj/VA+ZhWF+8bhClWTq
         sllKSb4puAUhMsMwLUaerpid+6nEGzDXKyojyi0KTVki+pO6MurIuJJYm70H+/MK2y9n
         bbFIv+mCgE9tWIZCVy3xY+4GMz+SGERZoJqmEBdWm6TT8tgkqfugKooaGsSGrQxv4JzD
         YSjA==
X-Forwarded-Encrypted: i=1; AL+hErEOoiN5/q4X10gDo9LxzlqLMMcIEFvToQdnPxL1p79dzsTLBj94itmyp4QXERYDIRXtlCzWbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFI3CJTq2CNcrcIMdhCTbCGqu56eOU7lnCIWru+UINnlE0ng46w
	KGWmuoIt2pZFup3+icp5TSuLqeoum0QjVcO9bZvl4KN0VetcdJPgFo6fQEONGARi1/s=
X-Gm-Gg: AZFdTZcwGf7EGrzCfq5C32Jinf+r5W823Sq2H7bwrOHPPv1RxHqfyQeOg/yexNgA8Js
	gdMqR/956yvyX8aPnPe2bATLt5ckVSWoHBNsAdoR3oaFDTCgKE3hhvyyj1SpxQnmcUh/AQFpc5l
	/Xr5yVntA41Ia5ABJxbpJl2YC+XUs2H7E8TDUo8doU3vNhWwjx8Em3MONFbb5t3F/N2vtF849FT
	mzBB5GDmIdJgqamkSelmmqqxMIvjmMmEOMuFlnpF6u6mx5TvLtC7XRMWSLL8VFoHArQf5Gl+U7k
	54Gtv8x5RE++7zDhFEvnHbm3vX8ikxa1swOCmJyQgRNuI8aONiIuqClbns9wHukD96f86wMGAdG
	e9TggB5uU1NVfXmSEEzDbe3oHp8b0TQTm/QAtk1Xg8DFcLvNKX+HYzifJAQZs1NkrI+OO3Y7D3c
	85gpLa9MLNiEWlksQa5ePvz5OMD+VeX5npGPJBOdmhLIwmVxHiS0DKhAGhbM2bRZi1XedValGup
	xbyFH557dELdZk0wE7gZNepBOAnKPWalZgdU8hb3Tm88VMFIVJ0NhleiIqhIUA/51I/6YqVi4d+
	TgPQ9SQXiDOilw7YXxaEGbb7Uf1AaLjAI3tZ5ehggp/FqXS1PDvngrDk+TxGqdbnY+ydos8twQR
	kCtlYMBhFacjuXGSYgcbFWcIG6xXPidU0612ALvqLaSLWLBcV29FOM+b/bgkMT5GtQi93hrWM/N
	r7OqKfm58dIA/b/wvCpBwzyJC0Ym/MyMurTTeKr7R4ZfsK7aTkZ5uhwpl2n0NeF9vrTx4tN5cif
	o9tosk8UVUe
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr28075103a91.7.1798899265501;
        Sat, 02 Jan 2027 06:14:25 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm37211216a91.4.2027.01.02.06.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:14:25 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Masahide NAKAMURA <nakam@linux-ipv6.org>,
	Shinta Sugimoto <shinta.sugimoto@ericsson.com>,
	YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	dennylin0707@gmail.com
Subject: [PATCH ipsec] xfrm: reject migration of ipcomp fallback tunnels
Date: Sat,  2 Jan 2027 14:13:02 +0000
Message-ID: <20270102141302.325923-1-dennylin0707@gmail.com>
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

The fallback tunnel of an IPcomp tunnel state belongs to the kernel, and
x->tunnel_users counts the states that use it, starting from 1.
XFRM_MSG_DELSA checks xfrm_state_kern() and refuses such a state, but the
migrate code doesn't.

xfrm_state_clone_and_setup() doesn't carry tunnel_users over, so the new
state starts at 0 instead of 1. When its only user goes away, the count
drops to 0, and xfrm_state_delete_tunnel(), which deletes the fallback
tunnel when the count drops to 1, leaves it behind. During netns exit,
xfrm_state_flush() may already have skipped the state by that time, so it
is still on the lists when xfrm_state_fini() checks them, and its replay
timer can fire after the netns is freed:

  BUG: KASAN: slab-use-after-free in xfrm_replay_timer_handler+0x274/0x278
  Read of size 8 at addr ffff0000051ecde8 by task swapper/1/0
  Call trace:
   xfrm_replay_timer_handler+0x274/0x278
   call_timer_fn.isra.0+0x50/0x14c
   run_timer_softirq+0x604/0x8d0
  Freed by task 49:
   kmem_cache_free+0xc8/0x390
   cleanup_net+0x384/0x6d4

Migrating an IPcomp state already attaches the new state to the right
fallback tunnel, so there is no need to migrate the fallback tunnel
itself. Reject it in xfrm_state_migrate_create(), which is common to
XFRM_MSG_MIGRATE, XFRM_MSG_MIGRATE_STATE and SADB_X_MIGRATE.

Fixes: 80c9abaabf42 ("[XFRM]: Extension for dynamic update of endpoint address(es)")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/xfrm/xfrm_state.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..2a6d21e7c056 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -2194,6 +2194,11 @@ struct xfrm_state *xfrm_state_migrate_create(struct xfrm_state *x,
 {
 	struct xfrm_state *xc;
 
+	if (xfrm_state_kern(x)) {
+		NL_SET_ERR_MSG(extack, "SA is in use by tunnels");
+		return NULL;
+	}
+
 	xc = xfrm_state_clone_and_setup(x, m);
 	if (!xc) {
 		NL_SET_ERR_MSG(extack, "Failed to clone and setup state");

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.43.0

