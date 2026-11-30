Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076969;
	b=Ab4VvrXgT0J3Tb7b492nbLUDQNkRLyhxNKH6wfaaZDngAE0uLW04/5G8WB7kekXo6LqR
	 sQLPnfBc9oqXcjXE8WhSXIHMsU+gi1J104I0MNw9KSld8isGLNDl3MctW6EM+JrU/0KlY
	 AeyFaDI6vuTaWorIoy8rOnN0ope2GzDeTtRNLDALC3/sCpWCVPNBGt/y6FEU6TzxgueB6
	 gS5NLbzp6i6YsHFe8YHDl4Mt7rTFGpl2UZfv0qaNBzYukUKwlXH+VUJfxMUxfmiPhzErD
	 o1YytXc1kyuVfthl3Yiyp4F/AwoF5ksvjBpMmJQ1MjKTDRu3Tqpw1jlv/zgfWN5Nnng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
	b=PsfXjdGMadCiue6IwHltMcJGUYLuaobHS4kXpxNUydcirI3vacbx6jBUl5WNYi5qGinQ
	 0ZtrIrT0JCCiZJm2kUD2tDb7Tr9leC3d1bYOBULNUhUghMyj/XoPGSanPbvIweYuVwZre
	 xm5rUAMnTpoGVrHBNgGup9hAxy06gNMhabst39lSbHfPh4GpFnmurKnEspePWnpqreFTT
	 kc29yo+X9l2EM+trQMF9drxkZE87xM/G9clJ+9PMi9QsROj1oLgWH2Ik5PGR7Pt020+HW
	 6AZZCPaQM/nXQj+tcxyHLoM/zwOBAf//hi3B6e7PokOkGZsCZtBCH3TqBZBBqAgPHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=YikIgjYi;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B2C606A31A
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 22:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=YikIgjYi
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso18311021c88.0
        for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076968; x=1796681768; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=YikIgjYiHKr2bj7V46DqSpxpYM9Pt5S28TkiDCO/Cb5haZNWxrd+rydOFoSOD/6wsa
         5KCUszWR3Fp5/T96ZkFoetZAwMt2KORx0UqpSIdkhn04taDeYsc3RD+CrwgwPRowJ1Cl
         spOENbQJ0ClUI62pUJDlA+1v2tblwgw819b3yd7UGe20uUc2I6qaHHQSXaH+nJhqSnX/
         ebYy92QgqVzt+xnun0RwUAdWTkUzHCowXzVS48ujvMbrdjjTbKVfjjwn3XAEilHYIjzM
         kgKRoTYZzTyQO5RmiUB68867gszqftrw7T1W7vbCLa+b9yzG7UkAFqZmN7RqSLNHWX+/
         rKvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076968; x=1796681768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVkti88LXOvF/K1bvp0asd0Y1FkiPYUub1s78SUkABY=;
        b=Sz+z6356c8hZNYhAZAjpuByIJoB+BvsCrCFbn0XVYDqzGzwxVtO7+Nhf8iaKNCbP5j
         i9P0/hs9nXiP/gXL3DRv+rtpfgEIUb4Zea3ruzyr08VY/9E55rs5qsJ6ZTYeEvQR3zT8
         h2tuFkHHvXaxSn3OJoCAFuWSFafZcjrpJbtUPELn6q/AeFeqGHrYVI2LbPVw+2Tl8ier
         kmX1fdvAXLFPNC6p/KUyRhRn/M5PY9jnrVsucUttYqtHwZVANNaKVyF9gdkygvllrUOy
         OP8ldlS+o/gBPTywSJIktAN92NiP6lpBVKm2LAVFlkheNwe+0vTV35M3rb9gok+jrlnU
         4DZg==
X-Forwarded-Encrypted: i=1; AL+hErFxT6GAzw4q1G4h+eAfm2J+QIWahAdqdKFRMRxijOpvLlORPZdolP1dk1Le7VJwcfhDQhG43Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8qbifqx5y23gwOqPUUNjLDS2AOgDlZlcTFtPZFgKJvQLNUkpWW
	oPlorPjaKXNLltQITxLCEyWBXljCQ2V2CiFpTAxrTb5KQ9EACWis9uTN0/+9Z93cOw==
X-Gm-Gg: AZFdTZeMLvVUPAxgZSpApWQrNKHj03GqF6s2nTi34rX3iwPffSOoAVYkaHl7fbUCT2T
	BoCSjUQEUXnqJlB+dLQokz99tEpGW2s3dXk+2aX1tNELlypFH64cV/JkJCHvsCWgDsusY3Hpiww
	5jFzUuqqhfiurVlzLfLRZX9T1tXeWyXHbrByfIbLwEiElLMAHZsswHEpqxyaNc5GQ8QqXWHjWlW
	A/pm/E+gCnCzYfcEKZl3n81vgKUiR2CaeJw6o4WMJFm0P1RrKUv1nkm4XmZCuJRYQRRvKn2GHKP
	0lmC0tSG+ST6yf1G2z/hKqpwgOVHy5d57KCxQTxzrroRUfGpjkk2odZXKUdaQyfiVlfgdYHNEqi
	+fNtTPumHX3qDXUuF0hY4EWqLHlVWdxJk5WX0DD4i/DLE2m/OcDWZkpu6akwcQwE+IsT1rhoytv
	+A46OFmW9wfBiVzcBSZEP9to5o+HCOnn7TVh87GvIqCYhJkQW/1zHgyNGe4bQtnbu0O9Jo/HvJ0
	fbKNoHZQ/vaSOgv8FyzQN5fuDT3N8zjxNyHRJ0L5btHw8/Oj9gtE7eN3qwG9xM4P9tTYUBqKVgK
	4TagYmO+xSeV85bPeFdUKa3J9Lim9IwOUbofZq7ekhzeaC3sZVp2c8qhqqU2uHEzO1dV
X-Received: by 2002:a05:701a:c972:b0:195:c6c2:c6b with SMTP id a92af1059eb24-1b556916d9amr34271623c88.35.1796076967830;
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm118747879eec.5.2026.11.30.14.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:16:07 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+b1976ad70cba359d@bugs.sh,
	stable@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH ipsec] xfrm: delete the offloaded state on the xfrm_state_construct() error path
Date: Mon, 30 Nov 2026 15:16:05 -0700
Message-ID: <20261130221605.663236-1-xmei5@asu.edu>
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

xfrm_state_construct() runs the mode's ->user_init() after
xfrm_dev_state_add() has handed the driver a raw pointer to the state
(netdevsim's ipsec->sa[i].xs, mlx5e's sadb entry). When ->user_init()
fails, the error: label just drops the last reference and the gc worker
frees the state via xfrm_dev_state_free(), which never calls
xdo_dev_state_delete. The driver keeps a dangling pointer and the
hardware SA is never retired. iptfs_user_init() returns -EINVAL for a
non-zero XFRMA_IPTFS_PKT_SIZE no larger than header_len, so a single
XFRM_MSG_NEWSA with XFRMA_OFFLOAD_DEV and XFRMA_IPTFS_PKT_SIZE=1 is
enough; netdevsim's ipsec debugfs file then reads the freed state:

  BUG: KASAN: slab-use-after-free in nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
  Read of size 2 at addr ffff888010e31b42 by task exploit/146
  Call Trace:
   nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
   full_proxy_read (fs/debugfs/file.c:379)
   vfs_read (fs/read_write.c:552)
   ksys_read (fs/read_write.c:696)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

  Allocated by task 146:
   ...
   xfrm_state_alloc (net/xfrm/xfrm_state.c:738)
   xfrm_add_sa (net/xfrm/xfrm_user.c:933 net/xfrm/xfrm_user.c:1072)
   xfrm_user_rcv_msg (net/xfrm/xfrm_user.c:3934)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
   ...

  Freed by task 48:
   ...
   kmem_cache_free (mm/slub.c:6764)
   xfrm_state_gc_task (net/xfrm/xfrm_state.c:621 net/xfrm/xfrm_state.c:638)
   process_one_work (kernel/workqueue.c:3495)
   ...

Call xfrm_dev_state_delete() before dropping the reference, as the
xfrm_add_sa() failure path already does. It is a no-op when no offload
was installed, since xfrm_dev_state_add() clears xso->dev on failure.

Cc: stable@vger.kernel.org
Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Reported-by: co+b1976ad70cba359d@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_user.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index a5fbe38839c4..d680de14ee4a 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -1050,6 +1050,7 @@ static struct xfrm_state *xfrm_state_construct(struct net *net,
 
 error:
 	x->km.state = XFRM_STATE_DEAD;
+	xfrm_dev_state_delete(x);
 	xfrm_state_put(x);
 error_no_put:
 	*errp = err;
-- 
2.43.0

