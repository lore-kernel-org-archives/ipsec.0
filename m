Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469866;
	b=l1F3nDm4if9l0vOHxIzkBcqnh62xRwTI/QLyDoPRmPwQYRaHTbndZvDYyQOrfBcKw3z/
	 XbbjbUEbQZcLhnwNspJlxfHRgBA1nr3b1tJQpR3LFnirugV7KUwIFTu27n5mcNo95f/es
	 Xp5psNLfnLKQ52xlBtmw/mzRO7o9fqHZuonjgv4HrVPVCPmY7H0mUiA3MgTX5KbeMB9zp
	 ePqbs2aVlpdQRrrbvFineeClifiO29K3QyIlp1e3K8SIQujcoMW8FTdHRpJRUsgj+bLTi
	 RORL0xk1jkfax3ZNgIl/wDgyJ2l/wOW2gbIFUXpf3NLJZOVGIBME8o7ueOkISpu2b8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
	b=ig+G31T07hej3V2fVuYXWtmtfa07kSdRifFZJ93bEg+DOMfXBhXMVt8y72L6qkrhftPE
	 FxdmZbT2EdIs3Ch2YYXAPf4Sd1od9nB6MW2lt1AFtDAh0l7VJuoVEtNj76afUZQ6+a7oz
	 usJ8UwRwkpsRV+LmSiCoWfUfFtD3KC5i6XcLP6QbaBkuOO0dFkkcqFKRVG8noZLlWy1eb
	 ppTJ/L7l/MT99rjDs5MeYexH9A/0Sl/m6MsiqndYW1KR3EBAGm2Jtn/clfm1deFaV2to6
	 s8YROXExDU+IuDpovF139tjBtkZk/S8+sIT8EFuMmoqlUK3DRs9ns0yAFabR6eF//VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouR5o6KT;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DD8606A684
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DD8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouR5o6KT
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a03b2257so34049935ad.2
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469866; x=1799074666; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=ouR5o6KTnP0To1P+JJT3ES/C5VT9CNdrWID9NnB7ISTBLT97NqU3otteUEFDIw+ftU
         vP+K1WXMuIjvyiSYrPTMxFQMrfd0oyZStSe3hd5yj10alhQh5ddBmck4xku8tQoGotAN
         yYij3lkhyYt1qX6la5Sb00J/vcV496uV6X0zypVWrNBGXGf+AFkukTXZwBLbYeEJVyF5
         zbQK3jHF1nAZ02S9w9mEqWmm/m3eUDK/AOoewXOROmUCgVLCLu0dhaI6apLeOcH7csyi
         2okMeIuYiNOWyi8EIV4CmD7gMBclZ3vnweoDIJb+CEkKAdls4ZtgHd8aeN5Li/HQ99kx
         cjdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469866; x=1799074666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=fSPJNhMjjO9RLX8QbZz7vKhJnH93XZ8PRgPgDzapJDLi0WEsLypWWuzRV2kp9kviVM
         +rkh8q3IZo19DFw5tzhBbbj8+6mmg09WH/zrlGOkauvVyU0pVaTM/wRC4XM+EjjjSuer
         jXVgV2DHLIODMZJnVGurWhg/4wdEAc3VG7gtTm37j/zxANEUchqt/tTdq+TYNVF7C1Lo
         wCcxtuNavN54axzXVRZO7iDugpXpDpJjt3dTT9XiERmsdzuavBqgdiCtvOD9zLPUKxHm
         wUIWISHNULOKrvN+gvXzZYLueu6+VMtiD4xrUFVqZ/BmhD4/Pbn55SQ/yqjohAZ+8dnK
         60GQ==
X-Forwarded-Encrypted: i=1; AL+hErHwS1H/RpV1qGwFhwRcBWVyBbj0/FKx3K7g5AB8ywynCZad7aCk+wu2gyPiq/OEiXVD4HrSyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE74yycyya7thaDlsA1ukJcPOxoYA0y9TG/37vxyM9OzkrzHuyf
	joS8ls9nRJFY/hB4xrMNHO3xlVBUN9Uvpb32D1PIIbX5aSbx9Ts0nTr1
X-Gm-Gg: AZFdTZf8qsVtjYvY0lvhxP7+gVDh3+tjsw5j1abLJEr/HP07v2hE3gIEqKXIrdFJCul
	LC1OdsFvJuf+SqbqGrpKiucY7SgJttbiYejHECJ48Y3LjWj7c4D0ce6WgtncV8pwp3Pc5l3aKH6
	F2CpIgPT8Cc7QBKFGAx0pXizdgUBLRnnQKtkZnkyxDT4PRjG2k7+NFBHkwsEH0hJO5XpJTTnFz+
	Xhi766WqdL1CbFXT7gfuUlW4uxA5NooRVWOdPsDoK/batHle15M3NjMYD+w3Hj6mHsYeWTuMTuq
	7wc/AxqRoXe+krRtUQ5vg7dhrjK5L1MwxscUoHx/DphuOtpC9Vi24W9NdDIVakwSZNSGgDk+wYu
	DLmYnq93UmzBNAAMFUweNYhOekT2Rii35Kqe/WZQ9kZ3LbX23y9OW9ZSeYmgyfJMSFHVQkq97Ae
	1Ip1691p3/oaTJzxxzqCyljdwxHOajJbyJAQNUEV10joBumo/t+S93efLYEEzEXrgX1qcaBpkZt
	s5CVccUk2a4S+u8+CfzBmOWktbALnrNHq7N+uT7SqB2sE8S+UiwykBRRyVyAuVFn9dmpafwwHPI
	VANTEQRFLnCB+7Iy7i/f5eyzGstcgXnzWKksc1HTYocOnvhWA/mFthp4kvE8CVsNQm2er8YXkNg
	jZXFf0fi1uEYrCgncYmITYczCrN1KEg8z3TWQwN3gOZzz4uvljz0+4d/1TaYYdzDCTGLmiSrp6n
	LFkERRdmvAGlYR1a3Kc9nyldU0S6rJg11BdliQtIverzSAtbyfVyzPSYJxjQ9+SdGJ/QVxIhbFr
	5rvpIEP7MqfXGhOQYZJ/7iP9GK3YQpU1uUpP5I+ON3Pro/1oWsrYTWHhu6LY1cFmLpAtEisiTbS
	mJW7
X-Received: by 2002:a17:902:fdae:b0:2f7:294a:5f9 with SMTP id d9443c01a7336-2f77233b372mr174023795ad.27.1798469865725;
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 0/2] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Mon, 28 Dec 2026 09:57:35 -0500
Message-ID: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes a use-after-free of a net_device in xfrm_dev_resume()
when software ESP encryption completes asynchronously (cryptd) after the
egress device has been unregistered.  No reference is held on the device
while the packet waits in the crypto layer.  It is reachable from an
unprivileged user+net namespace, with no offload hardware involved, and
was confirmed with a KASAN proof-of-concept that produces a
slab-use-after-free in netdev_core_pick_tx() <- xfrm_dev_resume().

v1 was a single patch that pinned the device in validate_xmit_xfrm().
Review raised three problems, which v2 addresses:

 - a reference leak on the espintcp synchronous-consume path, where
   ->xmit() returns -EINPROGRESS without a completion ever running;
 - a remaining use-after-free of driver-private state when the crypto
   completion runs after ndo_stop()/ndo_uninit() (the dev_hold() only
   keeps the allocation, not the driver state);
 - skbs parked on the per-CPU xfrm_backlog never releasing their device
   reference, blocking unregistration in netdev_wait_allrefs_any().

Patch 1 takes the device reference in esp_output_tail()/esp6_output_tail()
around crypto_aead_encrypt() (so it is held exactly when a completion
will run), guards xfrm_dev_resume() with netif_running()/IFF_UP, and
drains xfrm_backlog for unregistering devices in flush_backlog().
Patch 2 migrates xfrm_backlog when a CPU goes offline.

v1: https://lore.kernel.org/all/20261210081220.971668-1-atharva.a.vartak@gmail.com/

Atharva Vartak (2):
  xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
  net: migrate xfrm_backlog when a CPU goes offline

 net/core/dev.c         | 31 +++++++++++++++++++++++++++++++
 net/ipv4/esp4.c        | 16 ++++++++++++++++
 net/ipv6/esp6.c        | 16 ++++++++++++++++
 net/xfrm/xfrm_device.c | 21 +++++++++++++++++++++
 4 files changed, 84 insertions(+)

-- 
2.56.1

