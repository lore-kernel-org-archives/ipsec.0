Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631727;
	b=FlqJH/OPX7GfeAMK7VwdYK6MeD5htIbbu1HtCJsV4a4i5w152mn0BtjI5jXNK8304TZZ
	 BtjR4hr4lgjudJc1cuLmKt3RXsFVhAc4Crq0e8WrV1zRigvODCVPeMa3rPQHDFTE5R75F
	 dXrIKHn6n98nAWCXGeyxwyEPsyNeQHpDeU0VnD+y5fxKkUD1pJd03rCCvHl73RK+PEIN9
	 bILMkZ4wrTdW/OYG3y7MBNFyvXB6gbdwvkZxvbxxMJajUsSC6HSwHma2YhgDCixcA7YJy
	 2G0NkjUoGXGwu4q7sFLVVvjUmzCGTZC3qWUXheGBpSUGnfHBeOPvpDo+6H7ph699CqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631727;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=fyPfnC4PEvAmn31FpS5IYVgX7xEDcjWjBR5f6fv4PUU=;
	b=5Gl+Ztiy5rRSmApCCVOC/6/ubIHWjNml4vEWi7xcXwQ94mhFG+2560DdY6lzuCvbvsY4
	 h5RaWVJmz72MArz8NXE11ytNPOBocXaGIrcU4PR4eJ1SSuALXMbhkkG4OH077pOL2Gdwv
	 UohU0ha+AkGDggtm9R1+pbYy48Ytj62CMuV5rmC5QYVIYl55Ss+Xv1BpaC2RkmbWqZZsT
	 ryCYV/OmvmxmbrI5jLoI0VUdn88N8xkaA85OHO8U5nXQymtzVkGKQcFe9HoqzKAS7cjmg
	 SjDY5T7Uaof7Ahq64F2kDC0uSmPtr3ok/9R0RHxs08KMz8Qj6lp0qqa6YZUkjBL/y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=YfZ+kpk3;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE79606A326
	for <ipsec@lists.linux.dev>; Mon,  7 Dec 2026 08:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE79606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=YfZ+kpk3
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id ED50520684;
	Mon,  7 Dec 2026 09:21:57 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id Og3-2EqeTF_R; Mon,  7 Dec 2026 09:21:57 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 764CE200AC;
	Mon,  7 Dec 2026 09:21:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 764CE200AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796631717;
	bh=fyPfnC4PEvAmn31FpS5IYVgX7xEDcjWjBR5f6fv4PUU=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=YfZ+kpk30uPcDgq7Wxs9v0ujuHxVEA0N4Te3zUejF7qLYzUaQfm8z2TMCo0+sIrv7
	 jhtKi9nMus4PM96fUPgfPHfLfnhxr1Bz/RKlmnhx7NZNCW2wLS0q+JFj7OYML/YE9W
	 sjVNQ3CskNPf6y2AnuwhJYU9+2WeTT17t+onWbHZ+H/zn7Y74lcJYoEWMgcMf50jS5
	 GCPOHgpQmZCupJAR9Ti6RoxItIVxO0RMuYlzy4PywlFhKPsPsRfY76lTJrfB/mSlwV
	 MS93tjmS9qdRaNNVUVlzct8ZkzN9T2DGgTkK9ZVRluCv3jjAk5gP0yFzsmwUHbBvOg
	 /uCWHUf8FRMOg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Mon, 7 Dec
 2026 09:21:56 +0100
Received: (nullmailer pid 915616 invoked by uid 1000);
	Mon, 07 Dec 2026 08:21:55 -0000
Date: Mon, 7 Dec 2026 09:21:55 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: <netdev-bot+sashiko@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <syzkaller@googlegroups.com>
Subject: Re: [PATCH ipsec] xfrm: policy: avoid an undefined shift when
 testing the auth algorithm
Message-ID: <axZso7Pi0QoAzrq4@gauss4>
References: <928a3d63-eb17-4192-8952-a9a74a89c5f9@mid.andrii.net>
 <179593186284.3146.17226586054560246501@kernel.org>
 <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Sun, Nov 29, 2026 at 07:05:35PM -0700, Andrii Tereshchenko wrote:
...
> Steffen, if you want the behaviour change in the git history, I'll send
> a v2 with the same code and the note moved above the --- in place of
> "no functional change".

Yes, please do it. The commit message should reflect what the
change is doing.

Thanks!
