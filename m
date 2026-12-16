Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429046;
	b=Qou1yWrm6vmv6J+hcUHrLJ9g782FOBxkjeg91BGmCQ9vaQleELcH1onDLTX5/s32GGF4
	 nj40zhROvyDdczfRSio4JtCbA6Q8q67Ha4sgGlk7CYRLxigOrQMF0G1ne3GoBA9BqCemr
	 +2C3vdK5d8QBtM2HjbX70HEzO1HloijrTPXIjVUQXQ1ZwoSYBNxjVFHq6QjZG6QcywLe0
	 X9IVz2Z2yC/HiSNn/iEogvQK/B+HZl5QoMCKppYtmq4l72nJeOcCQXETO6AZmr1oHU/ws
	 S+auFjmF04ckr9LUhgNqu4sQ6Kbc4n4r6sCOHoDNDnC4JyfL6iLJm0DeZR3H7yB11vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
	b=o9GVFUXvU+HLzbiifL1RIum6e4Pg4IG2w7xyKmRQo9TC5fy49GeTGj5OMVZ5AFygh6bn
	 B6BHiTtvV0rR8oXwOOSWzTrq7g+MVILWMgw/oU146XIkhNzzjOBH4aoaJwABmg5du9sv3
	 g1J6MoUvquWExnLRZ1TXN4jCrYxakcBzIMxwHeUpoGLZSfjovKltoLnHQwBu8SkS+AApW
	 gsXCvpfiECpXqOKjcJ4gUADq5Ja7JLXqkaLQB3IQY4hJ5PCCasB4+kikQwWU4gbv7qHav
	 neseFimi2XdakRG/OPRyNM3uu+Fd0848I16dZkS0taj7LtuvAvfgOImC9zR7nG0r4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XaFgcVo;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C0F606A326
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C0F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XaFgcVo
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso894574c88.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429045; x=1798033845; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
        b=0XaFgcVo81MgnKk/+q6R9t6JSwPi8zKzrAWHua2M7l9z748y091E/CJyBG21x51F/g
         BOftm371FjyYIixolaaVANuqVNIjAozQ9a5LpxLaYtS3wsQJs8Lfqs7xi1xGkrR1yVTo
         M82im8UOeDKqrSdC7Qs2X/fZJK2vi7vTAGTUB1CTowDKPvTUhJnHojRArXezTyU5/Bjx
         JQ0oCAujWfkv+YhX+SPM8nG+UbUDcqjtda2iOKkCe04WHzdhcjSmgBx5nUEhOtaU1VOv
         JYaxanz+VoD/12XWnuRp95pXVxKAoYmgo05he4mEgoxGCtWMrc/FOa/zKK4Btwxnjrjv
         Y2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429045; x=1798033845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXAYo0U/WLzQZlW6eL8ga3GLI3OTWS7PUhjP/TnPY6M=;
        b=w1c2XJOG/MQ+UTvlaxapc9HeparDM92tLQZCMExBiOizyCPuid0QyQKy9axpNI/vj5
         WsAXY8gfitsKsU8Sd2tCLUIyhNjexUw1LXhA9JO0d0ZPYQ9BXcDwnwPeVQAhrnDmpf61
         h8pRY6hZlh60UKp8EcY2IwkJ+Mdv/F/1wNxvmOKQwSiNVzllapktnU3zBmcmuDi4Vf0K
         BwUhxrIYxK0JLA4wexuhIz9TNMGRsxllVimFgMLXynYBu3un7odsijli4kQxUd4pX3Xj
         JxS8yP51GMqkqrjTwmAzIwL1hiuD5sfr1DkMshFRioIHoWpDS6C82VRr6+HOTQnjm+Iy
         fyOg==
X-Forwarded-Encrypted: i=1; AL+hErEZNjqAwRYmfd68iTEpVi1I/K6usgtsBqyud4lxt3pW89ECM/BCJNDWivWtxHXqMDI8YpSpZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEYD6E+ZAfBONP1INiOzibY26Rg0HTzWmunFxYQ9PNQU9SsPfV
	r35j22y7zP70FK46cNKnRkWN7ZTJs4TbGAfVGwk5zdpJEfh7SjuiFoUS
X-Gm-Gg: AZFdTZcbYvt1Lf1gN1T6QJGH0pMF8grnE4skqXkF15TbM0IBoHa0AoZ93VeHVmam8xQ
	7o10JGxObi9VJwwevl83f5Niwx951HJp1/1WHcnf7NYXEq9u+WPR4lp/j5rynNXBUYqL5VsjoKO
	+W11NU/7UuuEwv6BPmAbfjkGHhhu0uhIX8TylwA3RdJhRWGE81WetPvfyDTHySgZQzudeTQhmyY
	iDavLP5OFgf7YXZQeOCKpEPKJfvV5IrKlVWKpLFn/f6h8zxviduf61ZD4GC4vBCN7hmhOZQx7z6
	+VDT8T/otoIGFAdCUsPLjSAbibz99XkaGl0NvMTwp/rOn/ZqtvHJNwKRkbhwsOKuDmBd2Y0LVuk
	E4DT7FL+6vVVlTRO9gWOeDjQcMpDvW2iI+IWJE3pmpXWdHi9ECW5M9VdIXITZ9ahpydkV9Q1BJg
	csUZONPw54WSmFdWK4pwWEMG33RLrjeiZbNv6nffJbd+pMUtobrbEAuy9nXvWv8fE/6tpDT5GcQ
	FWd+azVT4+MJO7RUWOg2g2MjMAGPMv7pRNHlR6fghw4aW/YRbCaEjmR8wfbFV/TdY3MM4/h/Zcl
	nGNXUtTwqjrW4VY5G7TzI/UiU6J0LYuU8GrNEugNinKrHxlEHrIcbAg=
X-Received: by 2002:a05:7300:a189:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a546f2e08mr4208626eec.29.1797429044765;
        Wed, 16 Dec 2026 05:50:44 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:44 -0800 (PST)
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
Subject: [PATCH net v3 5/5] xfrm: use RCU when reading the original dst device
Date: Wed, 16 Dec 2026 21:50:17 +0800
Message-ID: <20261216135017.742-6-n0ps1edzz@gmail.com>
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

xfrm_lookup_with_ifid() dereferences dst_orig->dev in the no-policy path.
Route teardown can replace the pointer and release the old net_device at
the same time.  Read the pointer through dst_dev_rcu() and compute the
policy decision while the RCU read-side critical section is held.

OpenAI Codex analyzed the public follow-up review and helped prepare this
v3 revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Link: https://kernelthread.org/t/cover.1795769101.git.n0ps1edzz@gmail.com
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/xfrm/xfrm_policy.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d..b552e38 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3184,10 +3184,12 @@ struct dst_entry *xfrm_lookup_with_ifid(struct net *net,
 					int flags, u32 if_id)
 {
 	struct xfrm_policy *pols[XFRM_POLICY_TYPE_MAX];
+	struct net_device *dev;
 	struct xfrm_dst *xdst;
 	struct dst_entry *dst, *route;
 	u16 family = dst_orig->ops->family;
 	u8 dir = XFRM_POLICY_OUT;
+	bool policy_block;
 	int i, err, num_pols, num_xfrms = 0, drop_pols = 0;
 
 	dst = NULL;
@@ -3312,8 +3314,13 @@ ok:
 	return dst;
 
 nopol:
-	if ((!dst_orig->dev || !(dst_orig->dev->flags & IFF_LOOPBACK)) &&
-	    READ_ONCE(net->xfrm.policy_default[dir]) == XFRM_USERPOLICY_BLOCK) {
+	rcu_read_lock();
+	dev = dst_dev_rcu(dst_orig);
+	policy_block = (!dev || !(dev->flags & IFF_LOOPBACK)) &&
+		READ_ONCE(net->xfrm.policy_default[dir]) == XFRM_USERPOLICY_BLOCK;
+	rcu_read_unlock();
+
+	if (policy_block) {
 		err = -EPERM;
 		goto error;
 	}
-- 
2.56.1.windows.1

