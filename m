Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607713;
	b=C1lHlggIwztwZ70LKLLKzZpcSUkUoYGZyVmnEofREiXMSiRBWtiEGV3gjvIwS/NUOkQA
	 qPZ7E3NCL9td/AZvihpVQvJHHDscCjyc6FGiOTh6Ifv4OQYOKERMrFaRWS8vuhhzi1WHJ
	 mWBlGrCiXYoM2Xi1Juiww0EZOcAmW9Kl3pFJISY99rBuHNaw4/uotibDjHDjAlVo4MPi6
	 SxgADmDkWo1Nr/qKFGLiMeNtrmqUSPLAjrgZXywQzqR5wJmwKrislbhoR/mfxwpOIj9Kh
	 59JdsPD7z98yB43ws322s6alPivvL1sTaTXQpNcH+VjQRGqgwexoszH6JNKEna7GGwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
	b=qQrDuQeJ7EZtWWNyJMFLsTxHP8TH4Eft+euJnMfSVzrk16H0T+sH6n7rMHT5oNwW2V57
	 sI4wwF89Iy1ujVc3zyL/BuAUNoSHbXTXGBsWiBf+VW/fL+xuuzAvfBZL/ti9rUAXwobtG
	 QjJoD2pQWyN7YWJJsXRH3DnMLGxfStH3cUljowhH15RAdpCH/qaa//D8MUiNOMtysgVXR
	 R5lOz2p6AnINrTtOJgWQW9OpXhpFL0T0bu6xgizk13VU9u0ItGI022dhPg8SJNaGVwvlo
	 Gy5IbpjYZj4IpmBZZ8wwCH9yQw9ssJ1LqUBd+tYMPidRK6L0e1Kazg/P46HPk9R+kmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uarZpzQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DF2606A68D
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 15:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DF2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uarZpzQI
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91f0274f88cso21949656d6.0
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 07:28:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797607712; cv=none;
        d=google.com; s=arc-20260327;
        b=S9dtVFSnMFU6RuxRP/HtIw5ZzBXNivzeVmXvnWfP+4bs5bc5iQNbN47ptO428NZ0OV
         6Ik9LQ7nK1J+Lk+JqhPfzDmd5FuzGb7V3eqXDb9hXaO2C1/wuSg99ZPzuJBB4oRDz/hV
         WVlAvjwkz8U1MvkpJB4x7H95aqXbPI7vLVaY5a/H3EytfO6j8Gr+NiDKlqfkyuONOYYJ
         k6GKN38se/Ku4Z8pFLfxcDodgQEaP/WRP1/gJ+eeBmMgEtRQLhVZ+jqLNQfMWXJ9N92s
         BVWeAjIjMGFiHiWyZ6BZs8S+HjWCfqHHETWWIfOxHoZkNsVNWCTOsfRE1Z5RXnMhyWgJ
         OnWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        fh=f95Pg1TLhf3QcUvlWlBavXiJNbzm7SIYz6JFxNMDRoI=;
        b=lZot7w8yJ7UNjnaZEKxCPn1DfFs8xbNvsCGvc+VmSkRW/79IOXK4p2qonP+dMTNDkv
         RZy0Svbysj/4bHP/CS9xQgFccwbmYri3RJckQ+SS8LJUDV+PnbxNwwN6rJjnqcJJBrHQ
         97t/WceTciRdiHYTYufZ87peb2xawjMCGiO1x1H/qzQSGF3wH2VJN1SlS1pA/kllpee/
         FF64G+5LmsWopExLVZjy7xzhSkBBkAwHAQFBVmNZcqpb6L1HN6Wgm/9o2ocJdTEu63pI
         Knry1RY/QjfDtx1q3ocyX1UV1K9vqg3QDzcPjJ/5yIHy3PFtvylYnvzw3u2HiH3H0IFS
         WRGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607712; x=1798212512; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=uarZpzQIs+DIw3F+plJA7JEnOJMeZAlChKUPWCzpho9GVBp/2sdG25xCXe/Ja0U15r
         ROGSqXnWhSjPYIkhJOoXZM4YXah2SB1RNO7CfX3YP7ux6NLOABBwUpvDQfqmmcG0q7p6
         B7TqPcDXf4SKAyLUn2thdelWnX5A7bfjQ2ALzop+d7SYzASUL4UHa6YXe2EXvYBnhQjD
         4MeXo/UCtj8bOcp/j9MyFSRvftf+e7X+VGSXnoQuIMwJwSSMGrbFy4xAtRnVDde1wGZS
         tblK9TgRTGjsfQgLV7yYRGtygr6nZf5mHWDQabLrGmbi1yYLxCxKvGqSdNSOlRN2l9A9
         TkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607712; x=1798212512;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLsXfFQCE+8br1SA9iUfaMUoBdWY42sKIMz9nGkv+hs=;
        b=F8cyusfVmYsSNmH+JAEJq+N5qwKKpNkIw7/N7WE5BH63HDiwr8NwYoTmByofclVoFS
         vRd4p6s6KJQ2AUSmz0UXH6qaq5vsyLEm1kccs2B3QeQDlsUez7XsDYZyS+s1Z61QzThw
         2FFU81/isCSznbzLBobCy9FVaB+RG99nl6IEoaf8HI6wi8OOGyqgimnkcnZfwNoQYxFI
         F2m4ChFW2Zo6f/xFur4yVMF/dEKBP7ZRgAeLJ26r18KW2XdvJsQr2PVeQziljITWri2L
         BrAjgwfNJVV7eQjgJ3fWoc2I6veN8Qu3HmcpkPSRGhg9MgXriLzgAvsBRSoaUTuraxgA
         YF9A==
X-Forwarded-Encrypted: i=1; AL+hErEHGBUciVCj2+F9v0RYqI4i4Qyb6t3kscMoFuOgcLFvb+wLcCl4P+qh2Qf9PQ2x8VNCAol7qA==@lists.linux.dev
X-Gm-Message-State: AB4q+uED2unwNC9YMoBLLXSU9LRlOhlV5ql9+RVoCB8MXun4wJyAe42X
	MNMKCQmBzZ1jjSDBpSITnRAcQuVf+9GnMfeGyry+Ve4NpE3I+gzFEs44vOmgpByT5phXUXEdq3r
	7DQq8rDcNGX6XJmWo4d7BfWRg0Hr3GCY=
X-Gm-Gg: AZFdTZf1Of6WHGZLsSd2inmv2s42BdfX/intQSTU3w4QwhIBdWnR1odueCM6C7DIBet
	rMTDF5RvlTANOdzDL7ZXHHnWFV9lu/+QAij5OwaGk6OFsCd3rJK/pQFOeSOIsbkR+Kd3Gv3UvKH
	uAMaQP7U/dt2fmDSZwd5CSwq0NGxa7ZtSOj/bruQzZKexnDbmZZMF7Pc9h2sSfRgFAyYEuiwPV5
	vLv/VYRwwBnyAW/pS5S0tqXex6e+9mHCbFlY2E9gRYt+PsMwwduf4Z+x9B/RD4R+x67JUGLWDpW
	YDz6e/TXzC94CJY+2NmflyvuMoxFOJt/dFdON+zNYpbMKnQDxzLj3VIXQsftreqdqO+J32JBWBb
	KlF5ZNeqg0QyDLTrECR2V9LXAe51lAys7TimeczFVwgMGjprqudRfyDEtBVE=
X-Received: by 2002:a05:6214:29ed:b0:924:331c:71c2 with SMTP id
 6a1803df08f44-92453386c04mr103296256d6.34.1797607712222; Fri, 18 Dec 2026
 07:28:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:28:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 07:27:55 -0800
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
 Fri, 18 Dec 2026 07:27:31 -0800
In-Reply-To: <179756854321.3144.7071581838975162212@kernel.org>
References: <20261216151816.29692-2-samsun1006219@gmail.com> <179756854321.3144.7071581838975162212@kernel.org>
From: Yue Sun <samsun1006219@gmail.com>
Date: Fri, 18 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q5oLTiihjl0xeN7PH34dF0GEkTx8CLfBM99wSmsZLZitcDlC8dOqmubXU
Message-ID: <CAEkJfYNdquAa3du7TOTygwsFCOdXDAzpAeKBfthKt6ew-4ZXZg@mail.gmail.com>
Subject: Re: [RFC net 1/4] net: rtnetlink: Pass the request skb to rtnl_link_ops::changelink()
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

> Could the @changelink kernel-doc say that skb may be NULL when the
> callback is called from ->newlink()?

Yes. rtnl_changelink() passes the request skb, but a driver calling
its ->changelink() implementation from ->newlink() may pass NULL
when there's no netlink request. I'll document that in the
@changelink entry and clarify that the skb is borrowed.

Thanks,
Yue
