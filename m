Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041006;
	b=pSE66uVf5Ltw3J9aYxxbzvNVt/FiSTbFq4UvkoQioWQ6J+5XKzEvzcyzKu55FL6fEROR
	 AtojET/O+xX8T+lSIbo7P++8pz8oGvD6dQdPzKM5XofK9bMoW2yDUX8yB+4Orm0a2uafa
	 q8h/+oJJrmxt3dNNajJhWj/hNXjkztw4IxYtHpz8OVs5ti7CM6fA0keD4IhLgmZSpAI+c
	 BqOyTpqo1LV9Bp1NNjvQCZDuq0/gzUhNHorfCvGjMPZZLpQ02NZ1yMvumF6/qDKMGFzJj
	 V4DG53YkBP5p+6nMZBX7seGNGXvXERD5TercBGTDkxlvAiCdcg7JpJKaAo5DUgq3Szw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041006;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9VJhSv9gZ891MWK58oNfaAFdcv58fWNgEVp0w9Ki01s=;
	b=fdyw7lKMz4vZQMfFQRyytM+mgx+Olm8L6QvLA4WC8/1yvaON0tM7ea+MDJl766RVbtXu
	 wqu/I5sdPuL4DFLe3avQrOeMCmQ81L8bdZ1ZwZ7AAXYuOt0qjn+mlqXhcMx1drYLVLBBa
	 0+ayJrQzIVuwld5ebdm9iEExtTeM9OUMLWRyc9d9pH5fRUks0j6LQf+Rz2N8fg48ZF/Oq
	 xNH3eGuAWiYBjoSx0biaieOXeDjI4LSsFuv0dRizLaTc3wogcd+jzL+h53MTtME+CGr33
	 3OlHB9YbyDxqie2E5PHl3jgGcqkEmRoseNtEkmRrobgvYhWEehM40swgpCcqrzYvhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="AeMP/Ten";
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEDA606A31A
	for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 15:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AeMP/Ten
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=9V
	JhSv9gZ891MWK58oNfaAFdcv58fWNgEVp0w9Ki01s=; b=AeMP/TenC3H84ZSgK/
	pLV6tGiirgUcLqi0wF1ba42SPqGAjbedElsknZ64TQ+C2WnZKX1caJZCD+VCAyvB
	0jKmjzUlvh6aaci/gOcAD3xgbKjZIRpMCqv21jj1fA9ambP87mGMmHL1aor5gvGp
	ERhTFr20GehYyXs5tAcO4+nrY=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXnyB47Strx28TFg--.17451S2;
	Wed, 23 Dec 2026 23:49:13 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net v2] xfrm: ipcomp: clear SKBFL_MANAGED_FRAG_REFS after trimming skb
Date: Wed, 23 Dec 2026 23:49:12 +0800
Message-Id: <20261223154912.1027400-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wDXnyB47Strx28TFg--.17451S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW3GFWxGryDAF1Dtry8uFg_yoW8uFyxpr
	s0kr1qyFWDXr10k3Wkta13urW7Jr1xury5Cw4Fyw4fZr4YgF90grZ2kFWUtrWUAF4xJFy5
	trn5X34qkFyUXa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEuc_3UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlhk-xmsr7XkrqgAA3j

When an skb carrying SKBFL_MANAGED_FRAG_REFS (e.g. from io_uring SEND_ZC
with fixed buffers) goes through ipcomp_post_acomp(),
pskb_trim_unique(skb, 0) clears the original fragments without clearing
SKBFL_MANAGED_FRAG_REFS in skb_shinfo(skb)->flags. ipcomp_post_acomp()
then populates skb_shinfo(skb)->frags[] with newly allocated GFP_ATOMIC
pages containing the compressed output.

When the skb is later freed, skb_release_data() sees
SKBFL_MANAGED_FRAG_REFS still set and skips skb_netmem_unref(),
permanently leaking the newly allocated compression pages (~4 KiB per
packet, uncharged to the sender's memcg, leading to unbounded kernel
memory exhaustion / OOM DoS).

Clear SKBFL_MANAGED_FRAG_REFS right after pskb_trim_unique(skb, 0)
before attaching the newly allocated pages.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified before and after the fix
in QEMU on v7.4-rc6 (36727e33dc6a) as an unprivileged user
(200,000 IPComp packets leaked ~804 MiB before the fix vs 0 kB after).

Fixes: eb2953d26971 ("xfrm: ipcomp: Use crypto_acomp interface")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
v2:
  - Fix the Fixes: tag to eb2953d26971 ("xfrm: ipcomp: Use crypto_acomp
    interface"), which introduced ipcomp_post_acomp()
  - Remove the deprecated Assisted-by: trailer and update the fragment
    unref helper name to skb_netmem_unref() in the commit message
v1: https://lore.kernel.org/netdev/20261209080949.1268029-1-pointerliu@126.com/

 net/xfrm/xfrm_ipcomp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index c2cc88c8c360..3ebd6aacb4c7 100644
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

