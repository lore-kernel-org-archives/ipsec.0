Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803861;
	b=tW9OpWcARyUz+5pujJAEOKRjtAB+Tkao60sp5RtpbUEgUaiyZLALtxa/1wbSJffdEFAS
	 De/4tEcC/PNESHNYDcjBAAVTvBj7Xdqzu2ewirxBi3x74L7626kobvUi0WH0sJLBAh/LF
	 5XVSfx9+8sjKfUDp3vAG5rBrb0qxQ5X3g9a/qb13GFF/z7VZgFkkjH6IL5GL7V3qmLkNt
	 LVXHGJcCBiTu7UN+9gsf68HoP0K/C6vlzlR4L4GE/4UGZTAo4BwkzXc41Q7OHghhpGmEY
	 tump3NGSj9NuMZ9fB4b2OuqZMX/y2TpnGpE+smp5bhJZUuTGoKzzZdcD9DMJFKPBvQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803861;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=rtKyTlKEABL4N9cTglTKc0NU/7BysCt15xOD+IbvgYY=;
	b=ywmoqOqRbl+BalKwflKoLexM36FOEfyGZUIDWjD9iccrfzTCmuVmYRa2jZTLIQVJGfbU
	 erYMMC7h10M+N0JATYpS8j+DlngnGJLj5xSxEh1QNUs8xfdliNYX9iFdbhN4/U59ZoS5e
	 fNZycLXSS36Hajm8ycz8Zs37cneElqdd66Si7k9qvXPYRxgSbF0P9w3csOBTN/Sh338xB
	 cBWrazDWNsy0ibsIwFJx83PWMDN0k2bf+pzXMsxx96weT8knLY8I6OEgHq25iUCNNW2kE
	 w6awlIeQB9uGpbP6g0HgAMpzF7Av/jizgABpn26YYMcnojhDMMA0WWJu4c6U4vnWd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=HCGXj2D2;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43208606A31D
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 08:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43208606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=HCGXj2D2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=rt
	KyTlKEABL4N9cTglTKc0NU/7BysCt15xOD+IbvgYY=; b=HCGXj2D2z0S9nqORZZ
	Lo/DFsuxQmoPSKKag/4WS4y6+FFMOFQdPJ1bopCwR6E2D+7v5Kcfn3JuWgMgFIYc
	zAVSKTmsCbW/Sjfh+QhdaDtNOyPbq0P1mySEAzLEeKR1NUskfSSfwy8aKOOTsCBb
	T4gcbCYrBWNpfpvgnKkyrjifI=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3z33SDBlrn0f+EA--.24133S2;
	Wed, 09 Dec 2026 16:09:55 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after trimming skb
Date: Wed,  9 Dec 2026 16:09:49 +0800
Message-Id: <20261209080949.1268029-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3z33SDBlrn0f+EA--.24133S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW3GFWxGryDAF1Dtry8uFg_yoW8Aw4kpr
	Z0kw1qkFWkXry0k3WkJa1a9rW7Jr1fCFy5Kw1Fvw4rZr4YgF90grZYkFWjyryUAr4xuryY
	yrn5J34vkFyDXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEPrc3UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlhNY32sZDNMPlgAA32

When an skb carrying SKBFL_MANAGED_FRAG_REFS (e.g. from io_uring SEND_ZC
with fixed buffers) goes through ipcomp_post_acomp(),
pskb_trim_unique(skb, 0) clears the original fragments without clearing
SKBFL_MANAGED_FRAG_REFS in skb_shinfo(skb)->flags. ipcomp_post_acomp()
then populates skb_shinfo(skb)->frags[] with newly allocated GFP_ATOMIC
pages containing the compressed output.

When the skb is later freed, skb_release_data() sees
SKBFL_MANAGED_FRAG_REFS still set and skips __skb_frag_unref(),
permanently leaking the newly allocated compression pages (~4 KiB per
packet, uncharged to the sender's memcg, leading to unbounded kernel
memory exhaustion / OOM DoS).

Clear SKBFL_MANAGED_FRAG_REFS right after pskb_trim_unique(skb, 0)
before attaching the newly allocated pages.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified before and after the fix
in QEMU on v7.4-rc6 (36727e33dc6a) as an unprivileged user
(200,000 IPComp packets leaked ~804 MiB before the fix vs 0 kB after).

Fixes: 753f1ca4e1e5 ("net: introduce managed frags infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
Assisted-by: deepseek-v4-flash
---
 net/xfrm/xfrm_ipcomp.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index c2cc88c8c360..000000000000 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -63,6 +63,7 @@ static int ipcomp_post_acomp(struct sk_buff *skb, int err, int hlen)
 	dlen = req->dlen;
 
 	pskb_trim_unique(skb, 0);
+	skb_shinfo(skb)->flags &= ~SKBFL_MANAGED_FRAG_REFS;
 	__skb_put(skb, hlen);
 
 	/* Only update truesize on input. */
-- 
2.43.0

