Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434332;
	b=1fHv05nRaBtuQVYQk6JkeU1AtKnF/L4FYsiN/T89tcu2xJJQ37Aq3Iol71v7nMoO8lGa
	 j6jOlWk6WK6//kk/YxiAi8hJxy6eRuxyr1u4UstLnevloupKAnJsWXxRxqMOZZ0EX+6AH
	 RNha6rzltnWr3cKevYH+9qUbQEva2rLF5CI3Yuo9JgwpBQ8+BluVEIr0/cM0NClNlOUn6
	 UdgCuzRAJFQ/eatqVzrGaL7kCXHAIZ8Hx7yiY/KZp/oS4ca4oeH+aSrmm6mkWQCmy57Zu
	 FpUzgrYkdbQx2bb5o2lN0CsSEyf7uxMH+u+C6/KPmwB63G6eGs7VY6GrW24r4rpjczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=qzL4x0j1gKj3dKTxSLmoCFFPY5T2s+A0/97/E4S66/2ZrUbku5ZHMOsY96NyLbmNUXzE
	 a873bpGh3TlIzVyfpQEGJD8se5RKdmwOC8E8E8tD8z8HZm12g6zcFAyLB2gHI79NF6IVC
	 j5rWCw1fj3sjYXQ3OWKoT7eEIHoyQ3mAZQScwIcD1c/9aq3q1RI3OG9ywWHrQi7xCzEHF
	 Y+9XoYTZWyeerVSEMtf3Nbqatbr3sCZoPFCAbppIOFsC+SuLCVygax0lmbCh4gGEdOyr1
	 0B2FxS4uZnqmD6DTGKTTSgCQja2nJkl9FhlooOlaNWkBCtt9nI5xQZpM8MdVvnkNd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQ8WHs+D;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B93D606A327
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B93D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQ8WHs+D
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1525052a1so831857a12.2
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=xQ8WHs+DNYWrmH5p8b05BxFb13H0cbqcWWN01CCyswtd6yujGOGWEjxLJ7tBbEMf11
         52YI55jQ4rmQNj3fd2fmYpGGPJB0dtqHKEo/wmaWJ4VL/JBmlMSEBadakDtsyb8XkJWR
         KB+dwC7kKwwDDO1cny8Npg1uL40AlXG/LofYEw6cd1j8UPGsS+PZTkDPVgyQng1kSkOZ
         /TGRkkPn9Eg6rSIG2qqV4SQpPgrg2JBfAfzJDYL1mCa6peXuyZz0EKKCGmttZPRDb7lm
         jh9NKVYLqodgKUy9xEAw26m9LmcdTuMYjZgUd92AOS8TnW702vya9e2PQUzuyKr2rcbD
         n/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=ZuTFbijzlZF1vPBiyuWWnpO/b26vhF6Mqr3uMyGNtRGI3z+4LEK9OXQTKnhl+9yIoX
         nD2DbuRDh5ivVpW48PKjaYl0njaHlcWKq0rVBLTep8MreULQbbao/A8YZRPrj8LrYG1h
         wtaG7L1Ki514WWJCKy1PSbqi+PLLjTpgX1p5zSye3ZxnRfkXUbg5mwoKSGqtqEAZoFhL
         /L3YQIQKJb7JzM2Z/40um8PtjTfs6bOuoocsb4JTJyMB7eXWnHOhRb4KsJwh7BSb0EM7
         9gcnILLeAKKXaRGcqjRco/eOAtIWtqVfb76aekUg1a772YVfMOGFbNaZEgl7pmDtG31E
         SZcA==
X-Forwarded-Encrypted: i=1; AL+hErExt047y8uArfaucE1prUlLFvc9t6LUxM4DIP7HTDuq+puveo70ZAPeAUns1sLYx8tNE9KRSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHq71zx2IfrxMjYmPS83SdNz4KMjG6ZvmApTUkUmiVRwcbRs8yv
	jQmP02CWn922HjPeh1yucvOV2xrlYZIkFoegX490cSacfQvaaUcaj+YJ
X-Gm-Gg: AZFdTZcHP2i14AotBXvMk9jLUxt/1sHMicF69Pho1sC83qe85SZCT/PiF0v97NGQxXV
	8ATa4wccT6JQxpVUIFfuBzMVtYF6vTCmXIZvTlfHycZrnirQnpvzW79dOTCnkrZ4d28QjXYQ/yA
	DjMOVdR06DRHkE0uiMSX3MQnVToUcQVGO8u50oB36bAWUMWx9eKCMU+YIiGuZ2S8X/A9g7klfeU
	5Hjc08ssx/UT81GS2YvU6xmcdVDnLEDT57ct9emRyg9KypBbByjS/wP6+sX7zzHuMbE/XGZUxkk
	f3TpUxm0dKCS00zXFrOm7oUPP2VNHaACuDfH/2P5+szkAaBSyE2gUCmKNjcKH/8krGT9Ue3E9mN
	bcTJRqNMsK3HYiRmz+XI4j96ZP3rQLCGehpyA/oQmrQeVFOdIixAxvEIBFUruD4XVmvO9O6HOiY
	fD1xOKZVT7Kkqu1eJkcHZJstRjJAnpMX+3HuR4I+fwk/jn0HXz8z+HK/hJY4ud2Y6d/SBUH1rs/
	h+ppv4CuJ8v1v3ugqLa7MTxIbTiDv5lQvJTLh5hw+wov81NTb23HFMBEXa34JXHfIlUxzstBBiK
	kQi6VdpLj58o5ViMDc3FRd6DWihh/P2pQeclAEFsSysGc5MbI7ufcjn+9uLQfx3Zv9Jhr1l68nr
	3M5+O
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
