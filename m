Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.20.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116206;
	b=NqctYdtx0iK+kN1Q9/O6tUfjYiyIjwWTppzOahJkMviUUMUXz+qmkLFV9HNCGXEcKmPa
	 Ec2Dt1D0oKv80Y9XxZk7ybX9apS85enfZZ8mCZ1NOVQc1vEIt0BYTQInFHfC30bdd6jHJ
	 CCKbjqMB2GY2426yXcfw8KE0CuH4AwWYhzsWyHfIHj4aZWjujT2oDSl1wpttGRV6sKY8X
	 mDldiKTnk+ciPZygQt5QzfZAmrsCjbQ90333e5Q/itHlXkT7V+AiHTio1Xstuov8MAXQI
	 7kriLRKF4fsRDxLJ1l7NlpUN5rltLG3K5BJhQt5bO63K4uG12t5aHt4EiauuI6fgcww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116206;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=XmFje8/Z8TmkrFcOjZrch7JAqlE7+Lt3hhRMcjFYRG0=;
	b=CmEVrUHQqRjZptkAt+EPEEjs2iSYL09UrZvZ0sd+a4cOr/juYoYVzkTaj9/ouog5WA83
	 NlqkUNeUNBehUiVj5zm/6wVTB/lM7FNwJ6RUyGoA932tiJyu7UhpVd6S2oMoPZr01F6+Y
	 yKgjD9zRNlhSUEBW8rR8k1AkWJiZ0huhb0A6YvpxM0hSfO4kkvTsucpr4o2Nn8Q4zykJu
	 Gii4Dww94kvPD6PVQp6byVfa4ySyQAVUobohtO+6wbnZMo1n4Ymfud6jqsdst/hthWbT/
	 qEqnO+54EU8kVzijLYc07q1VLlwkISTxGmJobGUkFnfhiY+TXROoojOTctiK6QaxnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.20.220
Received: from prod-dose-smtp-3.daouoffice.com (prod-dose-smtp-3.daouoffice.com [35.216.20.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85927606A31A
	for <ipsec@lists.linux.dev>; Tue,  1 Dec 2026 09:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85927606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-3.daouoffice.com ([10.37.10.10]) 
          with ESMTP id 1796116156.514813.139989417338432.prod-dose-smtp-3
          for <>; 
          Tue, 01 Dec 2026 18:09:16 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: ebiggers@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	andrew+netdev@lunn.ch,
	csh0052@gmail.com,
	oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Tue,  1 Dec 2026 09:09:16 +0000
Message-ID: <20261201090916.52414-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201065711.GC7060@sol>
References: <20261201065711.GC7060@sol>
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
X-TERRACE-SPAMMARK: NO       (SR:9.56)                     
  (by Terrace)                                                   
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796116156.514813.139989417338432.prod-dose-smtp-3
X-TERRACE-CLASSID: Terrace Spam system                                      

Hi Eric,

I agree that AES has much broader support. I am not claiming
any performance or cryptographic advantage of ARIA over AES.

The motivation is to support cryptographic algorithm
requirements in VPN products developed for the Korean market.

Similar to Camellia and SM4, which are already supported by
XFRM, ARIA is a nationally standardized block cipher with
existing implementations in the Linux crypto API.

The benefit is not to replace AES, but to allow users with
specific algorithm requirements to use the existing ARIA
implementations through XFRM without maintaining local
kernel patches for each kernel version.

I believe this is a useful addition for environments where
ARIA support is needed.

Thanks,
Hong In-su


