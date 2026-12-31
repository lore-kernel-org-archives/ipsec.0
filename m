Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753259;
	b=x7YwNcjuLs9L1m66SEHFv6ZNhIrhJ9woqgnxRUL4ZT0S2gR/QXCgKcUhdfvdF9HQo5he
	 MC+t95VrgFluwqQD1mGhBWdUe0p450wpB7dUB8nHC11CCloyDJnWuNJlFyBkBp0xLBktA
	 LhzGpqIFcTdKRbPuPDYHB5MiPsCPshfSYFYPCl3Cz8lebEAcSWFgWnDX1gh0v8BhZvoT5
	 EChmALWy+lus0u2fjVmKGapw6dTgz5uSl+I7Ygnmok4G6Hk501J/2Mb4pNG5AqoED7xL0
	 GaQL7KB33gbp1CRTn2rkLqDIRPOdgL5zoxTzp3PiUmI/7tNNEKQV9UiJFIKkfUikBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
	b=FmO0w36bPP0ORLLeXzC/8NyeO4jfH4m+vAs+0foucmFs7blp9etwV3fKhlt7NEWTzLm2
	 xxm8RY/SSvQy/+gRRU1DSY42uePBIMsz9J0IL4cW0L+Rz5dxinifsEDwpq6+rttM5Ab2x
	 vhtVk4CfjghqBSv3v0T4ANLHl5gkp4iT+dSZdi8e+OlZaSi36YKwM6+vAXoM5D/ZWt7kG
	 ugeJF1bSr9G+o1vDG6guKY/YmHIXI2yIjgK3esENwMSFk0LyfEXtAmdajPx+O0iZ8dFbD
	 z81wAZb8P/SJCNoSfYBhZRrs2Q3x/rJbUq70zb/Mnkm6AzncoXJzAwLbADqs72ywpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pACdXmYP;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8967606A683
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 21:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8967606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pACdXmYP
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11237378c88.1
        for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 13:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753258; x=1799358058; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
        b=pACdXmYPJUfRPcPtgvUL3j9ygl7HC+twCwuxnqJGA9u3dfH6TMPPiVt0XWK9mcjQ3w
         zEfu7XrdPIMHztOdmkMahF7VYCt2PpX3TBv/ill/bb0ohG2v4pO/32n7rWZv5/6UTqwY
         vi3LYmi9a0nLq+q0PI5nT6Os7fkLonxDNYlBT9NG1EC83pS4/hzbrm9GlrF+A1PerauM
         2Rz0h8p/1NajGbwqnLYYSP09dVLXHHDEySJQzDS3cRU06cGla1LDX4LsJw7UhYLCAoPF
         zD3nspr56RnYyAgKZdofxjGL+VD3BXfBFGPP6pUE7aMid3ag9XgAxofKJ8enr6haCKCZ
         Z+YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753258; x=1799358058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BDWvgN0EC2bJZdHJGZWbV325zd3pSk/+aUXDZcOGzU=;
        b=15ZQqXCNVcBRO6TzkL//YBHHlnoHyT8DOVdNzM0d79sbd6J8gQlmM8vYky8BS68pWM
         vwy+mwOeLI695gwQv9RMT7BdmRJ+BeuV+9bMG5Vqgtr2RhqB7Ide/V4JR3ORU93IAu9g
         ut/x/Zwbs//Y05hoY3mlqmiiRpNFcPPnl1+FPVEXe1oxigQ5wCJs8EU4+ZgHKULqRJyZ
         y+nnBHzz84Dg9bsgkcgRqcoPolt7jHw4Q1V1XFoewKnQyQwFxiP2+H1KnxwZHAKREygy
         k+vk/Wvm7KQpU3ssCuexKPjQswM9LT8qhzi5zyLtjRtVTMsMIaUtuIzOigINTlWXCn9D
         tfMA==
X-Forwarded-Encrypted: i=1; AL+hErFoXOZGX0y0FoGd2WBaVIllF4aFPZxKhebAVRlY4u5Bwag40nZk+X6f3Mrq0nxDVwQ5GOvmeA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEz6dh4XiqPJOIB7jZVSzrfzsKwAbnqo+f6G0AGFMTzbJn6ABPz
	hIlGwq75VdHZaAHd7zpsvbWRxw4SFlejJM6SHZ71TPQgHRSljw7tpqkx
X-Gm-Gg: AZFdTZfAgl11NWNJWW9wUZU0xAF9cTRYYN4zobnw0HKodeHKAoirCOEeUxBya9Rfr7f
	XM6zV0VdlM2cw9d2MbF0zZ1l4fJFjVsWnPr7tlwydnie59EUm1sTA33gyg/IiJj+iPYUBqZQwRF
	Brf90JYTV5IPKCoZGdABA9708ZWaIO/79S664eHrpM74B5lvTtY8aA0Abw/DY9uuQFKRv2IaHjv
	oyfZQl/qF2c08gaKS2p3bSCGVVdsj3V9LYqPsOi+rVQPK9Ht2xd2oQlOY+6/axdxr0EgJRMRmLt
	uaQmow3ElrDzNEvtVtFwfDxPeGJHnhv7UGibTn6WLV0uGl6UudeMX+KgbRAtVBi3Tp3oPV5mfPa
	VpkFs+N83Hyc+rNNFkjoYmnrnHWHedTX8UEgvxmWqUs2SGHiCwrchIJKG2r4hvwuRSnTXh38qxP
	BUSjFqKx/R/xlSvXvsReiPC2dKhH54xE9iQwRt0dL522J2KU18MxLdKXjTsWF9gJTV1t6hvgRzU
	b6MFxaE59EMYeDPz7CiCwopgrcbkLrQPj7eTrQjse0M1Id4NqZub61hXCGmp30lGCOWE2uTzy7f
	MBlLcnwICI6Nf2yEp2Wtt843Njn/IPLNuCo=
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr26147351c88.1.1798753257810;
        Thu, 31 Dec 2026 13:40:57 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm99416314c88.2.2026.12.31.13.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Fri,  1 Jan 2027 05:40:49 +0800
Message-ID: <20261231214049.3331667-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202859.3225436-1-0xbeac@gmail.com>
References: <20261231202859.3225436-1-0xbeac@gmail.com>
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

Hi,

This issue was discovered with an experimental static analysis tool we
are developing and confirmed by manual code review of
xfrm_policy_queue_process() and xfrm_policy_kill().

The patch was compile-tested with W=1 on x86_64 (0 errors, 0 warnings)
and verified in a QEMU guest with CONFIG_KASAN=y by setting
net.core.xfrm_larval_drop=0, queueing an outbound SCTP skb onto an
unresolvable xfrm policy hold queue, closing the SCTP socket (which
does not set SOCK_RCU_FREE), and widening the race window with a kprobe
at xfrm_lookup_with_ifid() while deleting the policy from another CPU
(reproduced the pre-fix KASAN slab-use-after-free in
xfrm_lookup_with_ifid() and verified 10/10 clean runs with the patch
applied). I will include these details in the commit message if a v2 is
needed.

Regards,
Yuansheng
