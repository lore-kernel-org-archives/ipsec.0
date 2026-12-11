Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970465;
	b=ebKdEHArCV4Q6krTOfqv+uqs8VQFiyttjFi1LLap7DHj6njUneBGf2IbE4x+4lQ3fybi
	 utnpT9/ys9lDqLIrNwc3y1ZKTFB9I/6awB0NEjdwDAAAaxwBuXnN/KQrNrSBu6ykcmwYH
	 B/PUjXsmbZHcTMlOujkLLigmOToqdNquzN7IfwzQvvwyu1/UMV+OnIwmkbeBnjebalSJm
	 +zMHr/zCf3Lk/hGopgwydFaWdUWzjhomhyoFz46BamcjjcEmgxIFjuNOAdXsdysUbw9uK
	 ZL98V+W2LBOv5RY+JimyHMFViJNXrwSXyM8n+8hzmwIoaPbTyC71/yjZl9ZsG50QNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970465;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=2XtxfaAPZi+3TcGVTG1fHH7VhZDdgDKZGJROvDLnXfQ=;
	b=kh4YjuPi9gkwmZ3W/0PChJhFpEXxPDANahZbwvGppKyYr/8Tm0dW9nbyxjh3iaDKZByy
	 sp70GB8YL/hERQvDVHfAPUc7Icg/rKD41cFSii87MqwZp05sqQIybC5vbsSIWO/V5J4vY
	 s8TuPTKG/FORwZ1Nff+YE4bVo46oLxAuKyBw9s09j2CzCd9ObkJ9KJx61ZYSVOfV5abqo
	 vIdDsk7uO6LCIrQoH8O+jNRXLOMNjpjCzDzxMWLwi1zhcsNLBEEZ/NEifJRol9I/npbz3
	 sAZUkuyN69sC9kEOrwWJPsSyoVRCMv8C/NZZrD65GKMHtJMKisPeg/IvnE99O4TcjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=VfJRpYDX;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAC5606A6AC
	for <ipsec@lists.linux.dev>; Fri, 11 Dec 2026 06:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAC5606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=VfJRpYDX
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 5153220748;
	Fri, 11 Dec 2026 07:27:41 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id X751N1uh9trq; Fri, 11 Dec 2026 07:27:40 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 79C322067A;
	Fri, 11 Dec 2026 07:27:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 79C322067A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796970460;
	bh=2XtxfaAPZi+3TcGVTG1fHH7VhZDdgDKZGJROvDLnXfQ=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=VfJRpYDXuF9vS0yiQjPy7BX1NgKzHQ8AIO5y0te/sbAajgCAkaSHXlo80F2kC6G+p
	 Ri55+eu8fV88Hl3xxDuTEFICsBrxxtfDntbL7zsmp7BVD6hWdMWYRKFtaRIUo9p6mu
	 fUK6BOyMZuUp52eWEYQ32p1BgrVshnbIDBbfQK8PCaFxDoTImT3/lJWK9VAPL/wKhC
	 4CxO5ddMpRjiXWCACBVZBC5n6yfWOlBrG9t/X/wgM3xeQbbJn7m+xfeyBmzgN4cP6E
	 pHwZd4DDjtn+4goLqgmF1g3gYMqEnkvn9tt1XoQks++qhEMO5s0rczZHxAqXlwOIC/
	 iU+UzAAcfOy1Q==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:27:40 +0100
Received: (nullmailer pid 465512 invoked by uid 1000);
	Fri, 11 Dec 2026 06:27:39 -0000
Date: Fri, 11 Dec 2026 07:27:39 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Christian Hopps
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: iptfs: free the first skb on checksum error
Message-ID: <axuX258710eTMDvz@gauss4>
References: <3cb0955a-5a30-4c85-b032-c9a829131406@mid.andrii.net>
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
In-Reply-To: <3cb0955a-5a30-4c85-b032-c9a829131406@mid.andrii.net>
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-01.secunet.de
 (10.32.0.171)

On Sun, Nov 29, 2026 at 09:18:52AM -0700, Andrii Tereshchenko wrote:
> iptfs_first_skb() returns a skb_checksum_help() error without freeing
> the dequeued skb, and its caller moves on: the skb leaks, with its dst
> and socket reference. Commit 8579d342ea2b ("xfrm: iptfs: add
> fragmenting of larger than MTU user packets") moved this check out of
> iptfs_output_queued() and dropped its kfree_skb().
> 
> Free it and count the error, as the other error paths do.
> 
> The patch was written with an AI coding assistant and reviewed by the
> submitter.
> 
> Fixes: 8579d342ea2b ("xfrm: iptfs: add fragmenting of larger than MTU user packets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

Applied, thanks Andrii!
