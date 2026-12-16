Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434339;
	b=t3Z3WXeoesI/TxzPjm1lEVVy+rBp+ExQk/bUN2oomSNzQWKpoVm8KU5kDWDd7Vs4Tg3x
	 KTbf2i5uXLx21R9FC4w49CFHg9NbHhKdw46CsoSPDjL86PF2uUlrFt1wC7szB0FpSMaNN
	 /zKREFgWu4R3dfGqwxJqyFMtjk4dQqLH5b0afGl8+rWpou9x+egn8vhm6oqDysdfQ0bMW
	 9HNdJQTcZ5BaikZvsl1syD9/B2qfBe2x3CS2PJAABgFOTl1fZcKAv61B24YawEqucLA06
	 zq5uzOWKzTZXeatyhnw3cH6h7Bew7dAzfH3js7v2vX0uegchHG7W4XeUgjJlktvqKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
	b=0beyFbomRAfsK7bNCwop8/iMpYEsYfpl7XW5QgBkTHEKXRpMph5OyUCXvvsplqf6M4tF
	 xFEL3b/+nPk3ZFJe4uGi8RYGnimwzgsnx6P6+ZW2Hj1wWMuhjvYKP6+RtvwoNqpid4Wjk
	 CR1kCUm/jhkRk9heIM1Mqo8Fm8eZd7q8Gy3onIQ1wTGPFppPSA2wgrsjdHPdY4IPWvoPE
	 wybsxKyKXB3Hf229eylegbqTYpitNm89gtCeBwUt1z694jMkkEFlaBMrT+lgZYpKBlgTe
	 kNO7BPHk53htpTd5A0owBY5EAQFcV3jjmPGJmYCH6cbiiWcEUZk0QI0d5/4f+9PK4KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIZhK2hD;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECBC606A31D
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 15:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIZhK2hD
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so939370a12.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 07:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434338; x=1798039138; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=zIZhK2hDHXYLcc4LPjuNCaxPQIQjf9RLqyhU6FB/qT9nrvCyNPs9Y1fKw55qtvm5AT
         MAfqiVVl8Eb6lutMd/mdBJ0uI6l1XlxYhMD68+JRP+fBBMITguahYWmzSV9xbZ6HgRY1
         DU2p4em9KRys4tLpR32oqDTNEh1MynWMZqHr+5Ah8y+EB1yWQjN7R+Zp2IF3ZOdepc2s
         9FvEPya3frrsmbnHgLHq0aluMTJc11Q3HKd0sIPwJ71bKj54gOJMh3qLS0OMcni6Fa/3
         cU2R9y/+wY+tce18ugN+93ihN5UR09P2vuH+jJrJlinV9JMdhg1KrKP6eZx7sgu/H/CY
         pU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434338; x=1798039138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=MLq1HxS9zm4yuq9m8VCKR53+CplSaX/wKJPPYrWHrOLN8PdIE6UH6z9j0t9QZ0E0E8
         HcbS74qEIKbI/4QYh1MNggdf/HkXWK7gSx8tJDC5xHhNI+RHDWBC63BJit1QoD0UPjLj
         aCyBC7PSb3mJIhlGHPISit8G/zVYGroG3ff5rlwtRC3UiYwWU35ojTUnrRnUF0syZFi/
         i88gFnVKDMCYuQprjB9qII4/0AL+1ceE7uFpypCslsK/80mA4WRAFrfaI8/7cnjKgI1n
         t0ODBlGRWgQn1Vk+hCeaiM4XWRavDZoLmT0MedU8BAqts9OxaMzBqcYIfxnFqd9c4L+T
         oqEg==
X-Forwarded-Encrypted: i=1; AL+hErERIrPs3jVXXZ9uiWkpjTafzAKCoV+P+3EBPZOqBuOZ6DmwukpQTI/lQ4jEWA7rhWpFU7pj9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2qpHHk3TTNGGFX1tAmUcHx7iBxNYpBHEmykMzHrPMf/yNYyLL
	qKYjmt+5pNaf19dpTKDOHA8V86c5Tnqx64fb8ukNQm8Fd6mZ0jKfUBRB
X-Gm-Gg: AZFdTZc5EmoVexHe74jiG6jz0sE+IY7qq/EQ9le8OX1gohnBwB2tun8iHIwoqyhCCnu
	wmiJ9jpr+ghcjpAf1wi+DANhveY6nJxaJ4GgPRIxrxgVZvofL3WJTDCQdpD8tjHAjFalfqYAELL
	FWYjt053V36xrnTFnpg4PnO0ObwFY3EJAGKbMy+YMCFuCaC1AO+9XHoTrB81ECxm7bW26pyUb+n
	CpS3raHcS5hNQxxd9zzrgjWI+yKcXwcPkXKphsZ1TRPFVTm2GhtqFY0wmMLl0BCn1p3s1fn7+M+
	zuMSP303DuLseVoX9libYDslVYzcdSuN8tKH8zyA/t+UHtpVBrUK7cuNYcV8wA602joc3+DWrs4
	226cO7uWXx2ZPwJXFLPWMGPtizpeFhh72UJ/QZ3AUlqC240+yUctjBojKdpLhISDO6X16TYS+rD
	nDgH5/2oGOTesHdIm9GAmEiAZqgmYCHk719AcyQ6i2D4AuQnf6Wc4jS5MhGK8ndMg30G7jqbx3S
	8re904sojOxCZ/lgmzALfgcWltLvclRs94Nmy/Kj+d6z0/AS3KCHyKNlkCcHipEgPSJ5Heip7cs
	My6MU3LWvxLnOXk+IbN25nvkQbE9TLENE3LAFv2NOm568QJFXVtYrdBrzLQ6xmJ50XSJBfK/fS7
	xoHyzBvm+s5LxC+KUmbDWNHqqVA==
X-Received: by 2002:a05:6a21:3282:b0:426:a12c:c3b9 with SMTP id adf61e73a8af0-4282da30cc9mr2653868637.9.1797434338187;
        Wed, 16 Dec 2026 07:18:58 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:57 -0800 (PST)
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
Subject: [RFC net 4/4] net: macvlan: Check netlink credentials for bc_queue_len
Date: Wed, 16 Dec 2026 23:18:16 +0800
Message-ID: <20261216151816.29692-5-samsun1006219@gmail.com>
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

macvlan_validate() rejects an IFLA_MACVLAN_BC_QUEUE_LEN above the
default unless capable(CAP_NET_ADMIN) in the initial user namespace.
The validate callback has no request skb parameter, and
capable() only tests the sender and does not check the socket
creator's credentials.

Move the check into the newlink and changelink paths, where the request
skb is available. Use netlink_capable() to check the socket creator
for implicit-destination messages. In-kernel creation without an
skb keeps the capable() fallback.

The rtnetlink entry points have the request skb, although validate()
does not receive it. Invalid attributes are rejected by validate()
before the new permission check, so a malformed request can now
return -EINVAL instead of -EPERM. This patch depends on the
preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 1a930d5734b7 ("macvlan: require init-userns CAP_NET_ADMIN to raise bc_queue_len")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/macvlan.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index b0509b352d32..76165c8be4b7 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1353,15 +1353,6 @@ static int macvlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	if (!data)
 		return 0;
 
-	if (data[IFLA_MACVLAN_BC_QUEUE_LEN] &&
-	    nla_get_u32(data[IFLA_MACVLAN_BC_QUEUE_LEN]) >
-			MACVLAN_DEFAULT_BC_QUEUE_LEN &&
-	    !capable(CAP_NET_ADMIN)) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_MACVLAN_BC_QUEUE_LEN],
-				    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
-		return -EPERM;
-	}
-
 	if (data[IFLA_MACVLAN_FLAGS] &&
 	    nla_get_u16(data[IFLA_MACVLAN_FLAGS]) & ~(MACVLAN_FLAG_NOPROMISC |
 						      MACVLAN_FLAG_NODST))
@@ -1482,6 +1473,23 @@ static int macvlan_changelink_sources(struct macvlan_dev *vlan, u32 mode,
 	return 0;
 }
 
+static int macvlan_check_bc_queue_len(const struct sk_buff *skb,
+				      struct nlattr *data[],
+				      struct netlink_ext_ack *extack)
+{
+	struct nlattr *attr = data ? data[IFLA_MACVLAN_BC_QUEUE_LEN] : NULL;
+
+	if (!attr || nla_get_u32(attr) <= MACVLAN_DEFAULT_BC_QUEUE_LEN)
+		return 0;
+
+	if (skb ? netlink_capable(skb, CAP_NET_ADMIN) : capable(CAP_NET_ADMIN))
+		return 0;
+
+	NL_SET_ERR_MSG_ATTR(extack, attr,
+			    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
+	return -EPERM;
+}
+
 int macvlan_common_newlink(struct net_device *dev,
 			   struct rtnl_newlink_params *params,
 			   struct netlink_ext_ack *extack)
@@ -1496,6 +1504,10 @@ int macvlan_common_newlink(struct net_device *dev,
 	int macmode;
 	int err;
 
+	err = macvlan_check_bc_queue_len(params->skb, data, extack);
+	if (err)
+		return err;
+
 	if (!tb[IFLA_LINK])
 		return -EINVAL;
 
@@ -1653,6 +1665,10 @@ static int macvlan_changelink(const struct sk_buff *skb,
 	enum macvlan_macaddr_mode macmode;
 	int ret;
 
+	ret = macvlan_check_bc_queue_len(skb, data, extack);
+	if (ret)
+		return ret;
+
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
 	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
