Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927818;
	b=BGwah9AFrec+8LVnbQAPscit3y0kLhe7F0tf0MzY3hrWMyrfgbaMYI7VWkQFCgSJmhPU
	 PCSAIHoGAHP0aLluee1st67S3/IEOO31dD9hYI3K4VDHuQYACAhe5JGuRjpo/SvhW+Kc6
	 841FeESuXBEz6Rt0mti490Vv2wqTaH+xaRuopOTE4VgdbxDngkZBACd+QuqJnd6M4y8c6
	 RK9DEmXoBrQFZZlEhnf9MOlf5Z9Hkr9H9nY9RloCKWbvmdc7cOpmwlfBEXM9emfb7o2Rc
	 RdTiVIW63FVv19CCZlhm/NHJsYptWSNaiy2d17MB5ZwhAMyHjYolIKzrW7wJ4jsykvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
	b=IysGpjlnjb5PeBTbW0dkuEPMtyrNnu6IhKVeIaBPl/z6iIVJ8Xw3GxK2HpLSz7vJHVV3
	 UdwjwvfbtXo3b5FFI7m9mefR+4tBADbC+nrhkOMMFvfHJxPD6/UvN+AE7uNsEtNXySCiz
	 B+jatBjdGElzs82JkYrVYiaV955jmoIGovCn8RnEGPKbiYaLm3UK3vKZ9oLYt8bljdoby
	 PUx491tnCEIb0po6Hrz1VMMRxpYJrUuq/Ekh75oJhFZfLEv9t+KqpXCPhIHmIafnTfCck
	 jkfk0FVii+JCnugha2dmPYKqsMlS/oNnoBIrQ2Yn5bDu/AmK18+4M6J/WsK5sF0GW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EaiwNel4;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12D9606A32D
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=EaiwNel4
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3866a784546so13176185eec.0
        for <ipsec@lists.linux.dev>; Sat, 28 Nov 2026 20:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927817; x=1796532617; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
        b=EaiwNel4gO8YDWTERgb56XXeFn77HNmG5fWBdS6xIZvGO/RpGw5aBx66X5GxOaqWCH
         WqwTnTGvINTjpCGFpreNvRqZ49bDougZsCMIJl5Uz8NptMwVeXS6zPNJwZBqdLdgU1+0
         VaBHfdo5M2dr/y7fZxkSEe486OoZntUpWE2SCvSsD1cgTZZsjiH5HlxSAe3F2cLiBHuy
         eoDCC29uqdjr/ujAcvK6vdT/RShBNHS4ien8NDYI5gMIPejdbUQToOhsIpiqyemEQ+pe
         tdnlxtdkg3BxpHzq2aLhNLKZ8F8Dp+g9+MIt7G7FXotmeM0imRurORdXVnt38Y7Z8+Pk
         iP+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927817; x=1796532617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5215P+Gba7qRsJu+wv/lZWPsjA7r4ucEG6tTypfqc8=;
        b=mLnYLCifnFJshXVrKCOLf+GwmaG3H5PUPswnj4z6qNVTdTqtNVRi/DSsZAW1T7JsC+
         4ANF4nm9lW85mrdOnzhOz7szalLExnBqA5J/x3V2ZYj2Siwvpx/REdTxi0qgecrTbmq5
         1vDFXTWcUL0Mbp94irXDgl2j4PpGHOZ3Hfjvq2DFQxtGWk63DhlMYIvdBWiQ8SmG3rOu
         wvcBFxTqZ2w8bDmN5aRigexFykUvZov4NKhBbd02yrjoBS9+XaLJHjZ1s9jQkr/tpJ64
         XZ04DdrlVGCI1NVwvNuZH8htFfeNneDX9jxbtGz9FVL96nFa+O/zASj8CF392YpYPQz7
         DgRA==
X-Forwarded-Encrypted: i=1; AL+hErEwUKM5bsRGJpII3/KbyfSbu9MSUB6xJkC30I5OcZBBKD/gFinAJPyF+O5RflSGWZqqDuQg0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/7ogxQ2PRlQCmclzggeVDQT1p7GlpGztBMHuG49jArMGVAFUoO
	z70utQVjcQKQG/mxpCTyDsDQS0ZZQu+lyL1SBZc35uXm1g0LDDK2EI302JqlalBWWffoL7X7t4Z
	pXzZasjltpZAN8esOoPVyLOtl9VfZe/zm7lV5/snaj0rbo+MqlFd4
X-Gm-Gg: AZFdTZeNuYvrqusramczzMLE+CHO38rSnkQL6hi+DuFzMUglmBbLt7/5rF6Pg1ibtCP
	1LLflAPNWIAbPXPHdMMmiTZ9nAmtd10jUy+lXP7JFmZ15pv/wX1szB++sDvY+QUKYsegsZb2M9w
	uu1BE7nXe8+98lTRg9OdJYZ+dTkbu7nLaVwjUqnmdqGLohhmWRQPk2ev8HgsKLaovOo9J9G6PnT
	60dLqwqDvQerN6mS8MeAAoPnOE2gOad8ASykLownmuSsW/B9lW9hp36VCj5o6Th3WspMNN+lmJN
	geCcvn+l7hyZEMC9xQls6A4nyNZD+7tIdjkiMCp3y7kSALTV8BLI5pBWxOeMlipwl0qz9EfP20o
	VR5Mhb5t6rdhyxLEqtqYMvF0efb0=
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr34906432eec.32.1795927817091;
        Sat, 28 Nov 2026 20:50:17 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:17 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sat, 28 Nov 2026 21:50:09 -0700
Message-ID: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

__iptfs_get_inner_mtu() subtracts the SA's overhead from the outer MTU
without checking that it fits. With an IPv4 MTU of 68 and AES-CBC-256
with HMAC-SHA512-256 (80 bytes of overhead) it wraps to almost 4G,
IP-TFS builds oversized packets, and with ESP offload esp_xmit() panics
on a fragment of one. An unprivileged user can set this up in a user
namespace:

  skbuff: skb_under_panic: ... len:66 put:-14 ... dev:v0
   esp_xmit+0x398/0x7c0
   validate_xmit_xfrm+0x65d/0x710

Return 0 when no data fits and drop such packets; the get_inner_mtu
callback then returns 1, as xfrm_state_mtu() does.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master with ESP offload
built in, without kernel changes or fault injection: an SA that uid
65534 set up in namespaces of its own over a 68-byte MTU panics the
kernel on 2 of 2 boots. The reproducer is available to the maintainers
on request.
Tested: with this series the same setup survives 2 of 2 boots with
panic_on_warn=1, and IP-TFS drops the packets (XfrmOutError).
Not tested: an IPv6 outer header, hardware ESP offload, the existing
net selftests.

 net/xfrm/xfrm_iptfs.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 0313a43aa8a97..c204f41a57f59 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2215,10 +2215,11 @@ static void iptfs_output_queued(struct xfrm_state *x, struct sk_buff_head *list)
 		skb->protocol = x->outer_mode.family == AF_INET ? htons(ETH_P_IP) :
 								  htons(ETH_P_IPV6);
 
-		if (skb->len > mtu && xtfs->cfg.dont_frag) {
+		if (!mtu || (skb->len > mtu && xtfs->cfg.dont_frag)) {
 			/* We handle this case before enqueueing so we are only
 			 * here b/c MTU changed after we enqueued before we
-			 * dequeued, just drop these.
+			 * dequeued, just drop these. An mtu of 0 means that the
+			 * outer MTU cannot carry any data at all.
 			 */
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
 
@@ -2490,17 +2491,25 @@ static int iptfs_prepare_output(struct xfrm_state *x, struct sk_buff *skb)
  * @x: xfrm state.
  * @outer_mtu: the outer mtu
  *
- * Return: Correct MTU taking in to account the encap overhead.
+ * Return: Correct MTU taking in to account the encap overhead, or 0 if the
+ * outer MTU leaves no room for data.
  */
 static u32 __iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 {
 	struct crypto_aead *aead;
-	u32 blksize;
+	u32 blksize, overhead, payload;
 
 	aead = x->data;
 	blksize = ALIGN(crypto_aead_blocksize(aead), 4);
-	return ((outer_mtu - x->props.header_len - crypto_aead_authsize(aead)) &
-		~(blksize - 1)) - 2;
+	overhead = x->props.header_len + crypto_aead_authsize(aead);
+	if (outer_mtu <= overhead)
+		return 0;
+
+	payload = (outer_mtu - overhead) & ~(blksize - 1);
+	if (payload <= 2)
+		return 0;
+
+	return payload - 2;
 }
 
 /**
@@ -2517,7 +2526,8 @@ static u32 iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 	/* If not dont-frag we have no MTU */
 	if (!xtfs->cfg.dont_frag)
 		return x->outer_mode.family == AF_INET ? IP_MAX_MTU : IP6_MAX_MTU;
-	return __iptfs_get_inner_mtu(x, outer_mtu);
+	/* Like xfrm_state_mtu() for the other modes, never return 0 */
+	return __iptfs_get_inner_mtu(x, outer_mtu) ?: 1;
 }
 
 /**
-- 
2.53.0

