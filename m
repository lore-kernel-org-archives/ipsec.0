Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509082;
	b=YR3+dE0R9IRhDP2e89npYm1MCqebsJjvkNfUGDDOtNnJnbgUwJEfklY6Z1nNGxYfNqW6
	 6Li7kmJyfmV/j48FU/tEF1NcQIFUcbDsNa+TPYTPYft1fU/NqF29B/4IdERPPf5tDZjD3
	 pqtodKejDL7eP5lk6pTrEGsOlOpaV0KPpCdyNMGGpBTAjxJl94wQf7fHaPIHP1nZK4uoq
	 mXYRiu96rIMqlSPj1FWhUkqXYQW9UxlvSLC/NX8raF7JQpWYXKLbmWr/GRN7TxPhSF596
	 CZ0007vr+bjMS5NcGnnpG4DPOp7bgVAGlcxmPP9mjosJFoN2ypmuY1/G5UQHGqrdeVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
	b=jicgW5fumfkq7HOCysZjhWXfA5XnI0ZhDQFFiYgeOv8rOCBWYzdT/XO+8Y/ZnuFzLKDK
	 wIV41y6vIunJ9bFVRuCMla0QVslXeK3fvHzdi/GtbEkMR7qOp1MbUsgjGs4O3piy2ouY4
	 8mkAXcVbR4JaX0xWNxRI/fKiZqzASW/tXUT3QTa4pZcX1Le+/mKdpEJgU/8E/sFNx+oem
	 9zQQoQ8Zxi2hErfHYSHdh4VsPPNGtoFCc5J6xh1XH9GJBZDpo5nFCRtYn+9QdO6KhvFs7
	 UUL6zQE/RCrMEQY4SaSObwZMRoe7nrjvyS7/CNmkSCELE3prOu+/Nb9Ls6EBIcjCjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zv0qnl9E;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750BB606A330
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 01:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zv0qnl9E
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f76f7542edso40959185ad.1
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 17:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509082; x=1799113882; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=zv0qnl9EEOKDrhHiG/Wc83kH2O4fCwI64Icpq8xGuiLknp4X3U2aM/S4An7nOv07hx
         ZPnzLorqhcCvF/ZP51K7FT+jKrBtOPvFuL7HakZjf+l0q9ibQzRXzv1lGkg8UdmLvqtG
         saIdzDmTu8MlezpIH/j71L41hcy3zUoRI69jCP8s38FdBfJsIMUUL/mfXY1ndFVULU3D
         meOrKakDKWHtLVfVpMKf7cbbPl/TFCUszpnc2FXIWJyur9MGR+fpaeiQte0XL2HrWYd+
         jFcajHnZg7W3tJdo4E5I1A31cJu0+lW8gEaD/jC8iPw9VIUoFIxPLcsTgckpQFi5DFSO
         ag7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509082; x=1799113882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=Kt/Xr5pOm+mlArbzemBt2AbNh9ueT7ckIuTMCA3dYwFxQJFID3XHeD8+x5z9w6nBse
         u9zFfeIclPVztBvKWyydLcvAFSKCGb2YCxVSsYBucIwv6dzH5f8L7/C7E0f71uCML75U
         r3u1Eul9CQuj3vNkGw83zTy1F5yuYG1i2Ibr/DtzW7KmggFOVMUvbD3XjUjkahAihcaP
         eCnMG6m/b4vadkUoegLMw/V4cjQu9bM4CUTTSjeHRvYc2wPlUk9p+h+eGDhnvFt7Acqz
         W9Qnqxa6R64+6Rx8auonwgn+Xp2c534/rtwV45wwIuQ5wtoRB6xtv7C4ODUpc+JetgPz
         RSnQ==
X-Forwarded-Encrypted: i=1; AL+hErG2nHovllIuBtZmw2LUYdL1pHmx6rYI6TdxcGuqebLdobwNTnwn9vo/pFoIgaZJRNDc7BuGsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8iLyFgfAD1X2yniUL6YFw5nOh5Qzek/FYdynkLSo/GEDhvYBH
	LFlcncn830nf3TMQrMyGt6WZJBdUicQW3snQ2KvPYgaSNpE9B9wo+UBIky9ZKA==
X-Gm-Gg: AZFdTZdZPTbWWEosIgmXbEvLlSx6LVo5ANyjNTZCgX+kD3oIdkHBNFyY11Tuwvp5T1H
	3CD6Fgl+Lz0/6yPUNcVap9P+HZuUvNih+VUtV20kQLFRVE7C7Vcx8M1DgqXYTj0dsRE87dd23vX
	zZyusDvsolHiyurwJRUrpiCUUMpu5GTr0/dvJ/W9RGdJuqo5Wj9jYtTYDN0TRhLrBJIG7zIgVuJ
	bazOzdtEsVg7CeFt5Ym0yBBuuY8JrlYGswn3TU9SdGggyJk2Yn1Sz0CKBYVThOl1SZN0dWB3c/h
	7CMmFkrhXoWhnqG3BPWobPodvSXBXiGUtVBjCwxNiXm0ZXkzV0HEV8HC/aH+B3bKo/fxifsyzrR
	eG6WgPF19ZlGqr2qGLMNc3CCitITL/Sgjq/cdjNjWbMAjxP8ehdgmv+pz1SHO4aQdigKFD9uAOW
	CAtM9oKgr/jtt10FHzOGJyAl21lyjeYt3n0RVeljJGXwgshGCcPRwlfsysbe5xdfU2s266jHBYd
	iVXpn+JJzH6qBI1nZADRc1ZXuO/vq4HpdCr2xiIo+Wp3xxWwIkFAA4a7R11jTAGJCQE/pn55/LR
	rLsa7bilGunLOMVAAoNJ11PEEsVeiR16g/tbY4AwGWT9Ngo/osT9ySXyHQxgYO0OAA==
X-Received: by 2002:a17:903:3d07:b0:2f5:2098:999c with SMTP id d9443c01a7336-2f7722f8b43mr177993235ad.10.1798509081741;
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm136934285ad.24.2026.12.28.17.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()
Date: Tue, 29 Dec 2026 10:51:14 +0900
Message-ID: <20261229015114.84-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

espintcp_sendmsg() builds the message in ctx->partial. If sk_msg_alloc()
fails, it waits in sk_stream_wait_memory(), which drops the socket lock.
emsg->len is still 0 at that point, so another sendmsg() on the same
socket does not see that ctx->partial is in use. It builds and sends its
own message there.

If the first sendmsg() then fails, its error path frees the pages of the
second message. The second one can still be in tcp_sendmsg_locked(), which
also drops the lock while it waits, and continues with the freed pages:

  WARNING: net/core/skbuff.c:8123 at skb_splice_from_iter+0x38a/0x7c0
  CPU: 0 UID: 1000 PID: 65 Comm: espintcp-uaf Not tainted 7.4.0+
  Call Trace:
   tcp_sendmsg_locked+0x1af9/0x3830
   espintcp_sendskmsg_locked+0x1ef/0x2c0
   espintcp_push_msgs+0x242/0x330
   espintcp_sendmsg+0x4f4/0x610
   __sys_sendto+0x23c/0x3c0

The two senders can also mix up their data. By reading, a packet from
espintcp_push_skb() can get into the same conflict.

An unprivileged user can reach this without a namespace.

Set ctx->tx_running while the message is built, and check it in
espintcp_sendmsg() and espintcp_push_skb(). A second sender then gets
-ENOBUFS, as it already does when a message is partially sent.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

 net/xfrm/espintcp.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed..85c4e7f908a 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -294,7 +294,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 
 	espintcp_push_msgs(sk, 0);
 
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		kfree_skb(skb);
 		return -ENOBUFS;
 	}
@@ -339,11 +339,16 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			err = -ENOBUFS;
 		goto unlock;
 	}
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		err = -ENOBUFS;
 		goto unlock;
 	}
 
+	/* sk_stream_wait_memory() drops the socket lock, and emsg->len is not
+	 * set yet: keep other senders away from ctx->partial.
+	 */
+	ctx->tx_running = 1;
+
 	sk_msg_init(&emsg->skmsg);
 	while (1) {
 		/* only -ENOMEM is possible since we don't coalesce */
@@ -377,6 +382,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	tcp_rate_check_app_limited(sk);
 
+	ctx->tx_running = 0;
 	err = espintcp_push_msgs(sk, msg->msg_flags & MSG_DONTWAIT);
 	/* this message could be partially sent, keep it */
 
@@ -387,6 +393,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 fail:
 	sk_msg_free(sk, &emsg->skmsg);
 	memset(emsg, 0, sizeof(*emsg));
+	ctx->tx_running = 0;
 unlock:
 	release_sock(sk);
 	return err;
-- 
2.43.0

