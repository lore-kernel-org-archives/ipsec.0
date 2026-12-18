Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607718;
	b=k1+1td32g5+5lhocc8OaFZHWkrLQnq7tf09bPeyJEIQ+nxxct6cF99AVgRPVcqFw6JQ/
	 YTIjP2NJzqBmR1vofnLmwp17tb2BX2JS0piM6CylOgCjhFU7Th4jg2e9bMC3OnJmmbxK+
	 4IB8RIakIAitSlSYmzYLrJNDU40muRfMe9hvvgM0bPvGUQS2Hjo2EqtaV2aqNClMq0ggU
	 N57PEyeEEW5fb2qQT9I65gSwRl9q6vYiReTxJuh5yzySouqgAcmHLnF/Awfa0OgphTM76
	 6wlmBz2yKW6Yuup9TPPMe0TmPLlgr3AOEYeyqYAV7jNfEcY3JmXQ/l3mbUCetaqNj4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
	b=cZ+8f2NZ5mj1ce2VyoxHwchst5JS1l0mwCDNovNTjbcPSLCZ/4jXON/Rn1Fhgk29jAZm
	 D9nwklx33WnPid6qI7o7kxnYQuSd+Mx1iG145y21ERM6KYHtoV089kC7c+wxp/Vw+t5ua
	 NpAgl9BG7Rh6TJAh96rqcP22f8QJL4iw4A7Kz5Cu/Aatkhzl5Jcttf2tTdth0Sv3o6MmJ
	 UsIA+lV7G//6QUheqx24HbjYqeh9jbHTQFAZGp4SJycldtj7uUzZFp2Q4ZeoqdVI3qSU0
	 M8PtKt7hjnSp8hVqbIjMc1aLqi/ZhKIUMI9JbUWGGIhZZGxnrb2kIZ0VrBp5tH0pMXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xjuP/P1J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25419606A68E
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 15:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25419606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjuP/P1J
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243e459b1aso9940856d6.1
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 07:28:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607717; cv=none;
        d=google.com; s=arc-20260327;
        b=c4a6b+GrrY0ojPvXm78iJLJt2xQIZXvDArs79FP1+CaFQo47zYEtrAD79C1ozK8UP1
         vO2YmNtyhOYFLJGxKFaSYWBeUVMSRWOEVCYfFM+NUA7oiTPOmyaxh/wlNX72rU4cVPjT
         4c1KIyI4MoW+DRXyQqUqy9I1X+M21lm/HIHlP2WbMVcwdf6HiJAgMcMO5/bMLryYaSK4
         46DvnTStm4J6ykdtCvNj88wBJIprLvJ36HqmYatdBigl0K36EUrb1U4tTbnfBGXiLaf+
         6j/FDX2scFOE5tQebq/NQl9e4F8dT1K56uCImsNFgdW8okoch4Mzd3pNVoQxsgNQ+7TM
         qArw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        fh=GuAIgmGIFs8qdd+iV42SHWnLko2xYU6mGIF9WhZu0FU=;
        b=HGqeX4fvVhvjFdgFVW8kufmJGNBldhd9Grxd0GvCOl6DTyKrYl9ez0E1T592FkeYPT
         y/W2dYCBwkWRJnVAvC3NBLVRQr4GUT6yXvAlfxKtFpslECG8K0NB1g1zgtBsqgPPDoND
         fHjH2sPZTDIFwEdh/lmTViW6jG6eDtcFKtTlP5wTdIlhX5WcIKkr7soK+b2Jxgq36+zh
         JYXg02z69sfjJS8HRPInGqGNrsBR6HrCKyZtqRANsh6pXYqz4rcBSNFtrS+u9A8gH33+
         HGA26Mvw3pd7n6yhNiVFjTCDedVsUGYXPVIH9L6s6k+xUtX0zyL/1n44PvygnP2DcsE2
         Tzjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607717; x=1798212517; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=xjuP/P1J8GaCQpkZr8E2OL+WFpw0qvixYxLuAhijFMe5QnT67T6OCvBAN8+m8tzHgn
         AUigxhOG7cgmN880r8MD7m/AATp0NHFbXxIIq8RxaKGd/+8auvykXU4Q9FWqc6gYTfME
         Db40Xvo6U/EUlDPPPcPxdgRg5syz+zqyCdMJL0zBJOJrut8OuDcbf8sC8w9nmO+Mv71Q
         t7T1DoX0+OErXtCN//EKquUPIV890jO1CWRB23bnP6MIoWpRxjp65Xm6OIlzQBBLYKa/
         6Q5XbChb+GTj7DU1WoVNHoqiF6JgYLlAebW/ecRwEo8xtjtRxfDTje9ZonIwfqYWN4xO
         zrHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607717; x=1798212517;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhXcMddhfc9TNc/Us8DUf7fV98dTgbXw90pglQr2oTQ=;
        b=xtM3hIcMXsHjoim3jko/zHXfZAaqagVdQi9RK73QiCqeDoWyuwnRxDJB+nJYjpKO8d
         bNTDq/H7dz8MtA0LKVsIA9o5PF7wX8NR4JP1pwWEPogE4L7NQw1hv4VuNq9U7EtqNr0Y
         gFuw+GO0ui/ykpDeNA0od4/ugM6NtK1F/gPY2O+aUrSWJGlpy7J0BBiQnAbdcIWG+bBn
         OZVhnsLAEGHQX/jMp2pcDJVQbSAyVgRjXWzVDqWVp5Jd4jDJYC/KUqH26xqDiPzuMDuM
         KDS2snnKBvf18G9SVmZnv7h7YupMmGi6gyCruhsrOQmkuMaDS+5pbHIdi9tWqf99ZCTw
         G2gw==
X-Forwarded-Encrypted: i=1; AL+hErEbjjHw2XZk0s72Xcd4MxmrccRE3tzdOFC04HdqgupN1B5GZFR7QIFYkMfFyG+FaFjooNJ5HA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFgU5wQgH3jPE5cId82/PKc1zoDnCHynGSnbrZ1LUmWJdKlqhHY
	yM9SFsFs6EGgRLeFlC/X/PamBcrBec7iqULpXRTiEZSPMDxuZWtJ5Q085WYEEIRkVfCCpbsz/Lh
	sIiyIXi4EQxWNY/J9pmwzlX5bmj8jdts=
X-Gm-Gg: AZFdTZdobDcN0LK02WSqe8qraFdfiljRRPN5F+Mw6IZqLYYpPiPTuLzgMg5hgkz45GY
	zcU76wRMr8529AYdYWmsCYUBVua79SG9YlfCQzHrclBNpypmUwoxC8g4S1kkO2NkmSFWSnHf92B
	YCQjdssq0u5JlI1mos1FvM8GiuGnIJpffXjKXkK6a43jmzg6iRjjxBA2HFgHBDOkL5p2IBdUL+L
	F713MDpiLmbJwRB10leV+1LfUvXREJzNu/Qlc3reuFfZwgqYxI3qUZUqGqhBxR3c1hpgHHZIaM1
	29S1pu42uCZRPk8/I4/7/RVHXIcATkxFreibjCd2vUSk54yBqV5f/Q5/KoH+gfHVczf19MR2R+2
	+nH0eJsAko1Q6wn7Mn2daK846dN7waUbSvvXbUvYNT1X8Cqbk1bJ+ONxntf4=
X-Received: by 2002:a05:6214:f64:b0:923:c1b3:f9bc with SMTP id
 6a1803df08f44-92469a0b0aemr4140706d6.19.1797607717072; Fri, 18 Dec 2026
 07:28:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:18 -0800
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 07:28:02 -0800
In-Reply-To: <179756854528.3144.17912419392224309999@kernel.org>
References: <20261216151816.29692-3-samsun1006219@gmail.com> <179756854528.3144.17912419392224309999@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:35 -0800
X-Gm-Features: Aa3M54q0D0IBacdCTCqoN03vF-KGh9zoBau-kVQwHEOq2Aj7dUjgkZQC1_OwJCw
Message-ID: <CAEkJfYNexwUD9ckjtSgas0yeqJOj64j3Yt6_0ptM2J=bSPnrrQ@mail.gmail.com>
Subject: Re: [RFC net 2/4] net: rtnetlink: Check request credentials in
 cross-netns newlink/changelink
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, andrew+netdev@lunn.ch, 
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org, linux-can@vger.kernel.org, 
	bpf@vger.kernel.org, bridge@lists.linux.dev, ipsec@lists.linux.dev, 
	jgg@ziepe.ca, leon@kernel.org, jv@jvosburgh.net, mkl@pengutronix.de, 
	mailhol@kernel.org, subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, sd@queasysnail.net, daniel@iogearbox.net, 
	razor@blackwall.org, idosch@nvidia.com, olteanv@gmail.com, dsahern@kernel.org, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	maoyixie.tju@gmail.com, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"

> Could the skb be passed through do_set_master() to the rmnet callbacks?

Passing the skb to do_set_master() alone wouldn't be enough. Neither
ndo_add_slave nor ndo_del_slave takes an skb.

> If not, could the commit message, and the new comment above
> rtnl_dev_link_net_capable(), describe these NULL callers as reachable from
> userspace rather than as in-kernel callers?

Yes. Userspace can reach the RMNET bridge callbacks via IFLA_MASTER.
A NULL skb only tells us that the callback lacks the request context.
I'll clarify this in the commit message and the helper comment.

This series leaves the existing RMNET bridge checks in place. The
tests described in the cover letter didn't exercise those callbacks.

I'd prefer to handle the slave callbacks in a separate follow-up to
keep this series focused on rtnl_link_ops. Would that split work for
the maintainers?

Thanks,
Yue

pw-bot: cr
