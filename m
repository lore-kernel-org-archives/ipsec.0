Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821521;
	b=YbfB46eHixCcODA0LZcN8Vqb/MjITI2o6FtqgHgIHDJ5MewC/lZxjC0lddG5MbX2E4by
	 226+c/9Ke5+2ej5S103tU7h9zr8cD+pL/Bv7JYVvl0lrxAfHj/7yKrNSrpVC6p28TEqRb
	 C7re/PX7JBAJRgrUcAOfh8zoaHipNPEs/T/vzNTGEeEjRoe50cKnSTbMuKUK1nUSKEk2W
	 6sdj0Rv3KE071p0UQAXe+6RXwBQOMtqpmomV7VBHZwyuFsL/SJ5jtmJBktK0IMJ7gI8Pn
	 5Oc1K7/hisGd+LOm/P6XKRJTamdRN2avKj/Wm42lDrLoYABgVu397dDhlMBX3+T1zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821521;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nWhvFf3Gi7rUk01P+6tsrmt7EVCosyVzQkDH2Hwm8d4=;
	b=on/th9Rhjb0FIwwKWozqu+A3j3I7y2dfoDSYZmJcra2XeoZX9k/lkge+6IsigtZBEv7k
	 KLVEeYC4royAXs+x4qbDsx8r0l2sbDAi5MJLreAg5HaDFyW35JiSrv3QWcDPnJzql7GD4
	 XkjTy+fWl9m6tcyVnN2IyQLR+Kqscf6WELHDtekGrn1ipyeUkFgDDN1aJC7l6Ejq3ZJnC
	 WelU5YI2dL76nYutFdc/S40fpoLryyjALkVKn5CalWeHwmtxz80Qs5UxOhs0OR7+p+kbD
	 33kUZWdOoNJrIDsNLlbdeyVRrDV9PGNbIjWBCZrLpy2ZT9479s2W3IA24JKSQXpLrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qit3PYoR;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F09D606A683
	for <ipsec@lists.linux.dev>; Fri,  1 Jan 2027 16:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F09D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qit3PYoR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798821519; x=1799080719;
	bh=nWhvFf3Gi7rUk01P+6tsrmt7EVCosyVzQkDH2Hwm8d4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qit3PYoRp/tDmKRFrEvskpTP/MbWc564Btwu6QgsftjiYDHYzD+TzMgwbyzLK0YHI
	 TfZ3Zfb7RIrvZ6e0I+Kh7RDlGFVgqPhbHz0sgYTAig1VfTqo9+m3aiyBvfcbzoUVHx
	 N4eVP1AkDaVLoAJwxzRmYwcP+f1DSaG4lS5hllpjh58fqOU1GKpiEyxMkZc0A2d4Lh
	 BFo/CtbkEyz11S4yBieLy++iyZpwbDheatGNI43/JgzuTDs2B7GNnjYQ5Eq6LYtNuw
	 g2N/3dnmzjAZzR0X/AexbKIx6A91PUByO/Ubd2ABqGC/TekdFlUu74qXDzF36/f7p0
	 Gp9G9KF4tt6KA==
Date: Fri, 01 Jan 2027 16:38:32 +0000
To: netdev-bot+sinfo@kernel.org
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, steffen.klassert@secunet.com, herbert@gondor.apana.org.au, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH net] xfrm: state: fix packet offload fast path bypassing state checks
Message-ID: <20270101163810.96273-1-rc4d5a@protonmail.com>
In-Reply-To: <179882041574.3287.11463778217879068518@kernel.org>
References: <20270101161631.92061-1-rc4d5a@protonmail.com> <179882041574.3287.11463778217879068518@kernel.org>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: aa2c40e4389898b66927d2e0c1f4b8bb50b17707
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

The issue was found by manual code inspection of the xfrm resolver,
assisted by an LLM-based audit tool, during a review of the packet
offload fast path.  It was then verified with a QEMU reproducer using
a mock xfrmdev device implementing packet offload: with a software
state whose selector excludes the flow in the scanned bucket, the
flow was encrypted under that state's SPI before the change, and was
dropped with an acquire emitted to the key manager after the change.

Reproducer sources are available on request.

Thanks,
Ryan

