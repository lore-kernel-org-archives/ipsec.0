Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497728;
	b=MG8vAXnzUzKPZuXeWw62kXCGLvscNjqLEkkoqns/i2trZ+F7ABG7+WFkUVg0m94o+9BX
	 M8TFrfl5XAnJfyiA92hLgfvV5NBj5YUOPfMwIvfu4IO1NULtrbUBg7yygmq27Z9P8VfOR
	 0fUnSzc3bYSmRZs8atOds/dmERFj4vALHwG3h1a0eYOd+5Quzz1qVapFnYMs1Y9cSjGdl
	 tmyuBjDxP2n0CEhTYwOPFfKrFM2TWzLz8K2BdhbdHZop8v/AehoMtHLIVBTZyvQI9zPUh
	 qxdtG0kGm45sE8ik2EjwFv6E0XMic9FKb7iTN5PF5q6kXthMHhfzg8rxz3bo1/a6Thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497728;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=O268/A8u2vj8X7XZ8Ju2Il9aPnm4Ywzqx2MrzDH4jLw=;
	b=TXelXT5PvFLEYxHffn94y4FKA110djpCvOqc9ys9wny5EzlEvEvg/68c3YzLvmJ7AHjN
	 VFeJM6a3qkOTPWDufKsQpmkujXNRxDokgVYypC9QGqcFUkVDVY5wBrs/aCnZOK5YVcOk1
	 z8c6qjMaUA5LlVMFWwbPqS+PtFn5bqwd3oMqf/2q6VssfqXfDFZ8jj9n9QKlRPxAn5b8q
	 sN6vwNqCLJUs9Jm2hy5NfBaoL7Pqk2V/PkG/483lIPYQ0Iqtd6EKJ71KTEDruxuGkh6A4
	 G4HPPhp4UmO/jbcVcjFW88djlZlcVT3bAVDeg7tyDYfHPAcoR915uc8N33/CQRCPSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lt6XlqeL;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E59606A31D
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 08:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lt6XlqeL
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jql3t5tbjzZK;
	Thu, 17 Dec 2026 09:55:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797497722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O268/A8u2vj8X7XZ8Ju2Il9aPnm4Ywzqx2MrzDH4jLw=;
	b=lt6XlqeLeCjeOL3mEwvgLQEv97WvW7q2c31UUWBmBsRvZa+JltJS2RdwDjxMV4oeMJmNTc
	iVBpX/5mxll14OHklp2ZxQsF/ghtrC34ygZGu3Uc8C0PT30gIYGSGRkWeYp6Z/qOGlqHce
	X22s/n/AJUWY+d5p8fysDCsjfGvIzAwAAhanpDjWLxLcNsxhCViSBlC0rwiJK3teUQXZHG
	q76RnEVlo6kwQDwSrp/L8W0s82dmss3TendrL/NfROjIjFDezREzcNeWdNOHHiLMYFI/W5
	sga/2td9FrtNvKRITjhF54odHYXQ8ixAV+Hmn+td/De4ks8gVUR4U1oxKM+ehQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy removal
Date: Thu, 17 Dec 2026 09:55:10 +0100
Message-ID: <20261217085511.97757-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayLGtDLTHCuzw-b9@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com> <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com> <ayHEtP5eeny1Qrsr@krikkit> <20261216082544.161614-1-ralf@mandelbit.com> <ayLGtDLTHCuzw-b9@krikkit>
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
X-Rspamd-Queue-Id: 4jql3t5tbjzZK

On Wed, 16 Dec 2026 18:13:24 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> > But no other xfrm test is in python
> > so I'd keep bash for v5 unless you prefer the python version.
>
> Why would it be a problem? I don't think there's any reason against
> having xfrm tests in python. Currently there isn't any because it
> hasn't been necessary for the set of tests that have been committed.

Idk, I was just expecting pushback on lack of consistency but I'm glad
it works for you. Will send v5 shortly with the agreed
__xfrm_policy_unlink approach, and the python test separately to
ipsec-next, as Steffen asked.

-- 
Ralf Lici
Mandelbit Srl
