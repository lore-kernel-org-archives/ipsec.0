Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.20.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004700;
	b=kscuKc00l2VxJoX365G4GEztVsmH/g763ZwVB95dlUkPSUSm1SR5Oq8Q8oACwjQKrUW2
	 pEIa76HDTO5k5xBVHrJedAhRXkSXcgkN58Y4rlGFLBTteolABvgk0qNcAPcYwhaUfznrm
	 X00yYskP9dlWYNaz4lVTUWoKV1wXud/7IRKp2pBi03WnvpeyzuSZLZXAJ0pe59J77irJW
	 trK9tEKrbdstYUzThJuUlptHS+OHsX/NEWY/J62s/a/8P0rqv/F8dgKvB1XrXNlv9HoL2
	 ucGxt5rM6f0A5zxcNcOdlNynNFOkfkr0q9zn4O4DigX5o1aM+FaWT/s5emFLpXbe1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004700;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=HB7F9Jb1Dfb7FPT29Rennts2GXh45gXWRkXd4Pn2TrY=;
	b=PuQF8wtOfSdxRgsttFJWrI+WCOHZpLpWVd4gB3B3bXEE0anB+TWKNLi7v6nSW8Dqwh8t
	 qGKvroXsj7OBWfXq2orbdT+XZQ6G54lv1wtFKHKom8OZgvguKy+1yUH22ydGf4XV4zUnf
	 UdGS8Fp/yPQ1YggW1KuT0Co5Ea+Hnv1vrG4lFSK6zxi8xNZtjhjY34Yg2xTHUcDj6rH2c
	 +jWuNFKM2HItJqY5kFj4dn2GfUhCBwJen7EkV7yfblTP71+BlS8J/w6xjwhMDHYbUQX1S
	 YJ2AO5aU+433w1Gt/m204IlqJ3Phz513mQNkWWBXaHdRnAVBtMQJzOSqT0j51FuksXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.20.220
Received: from prod-dose-smtp-3.daouoffice.com (prod-dose-smtp-3.daouoffice.com [35.216.20.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D207606A31C
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 02:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D207606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-3.daouoffice.com ([10.37.10.10]) 
          with ESMTP id 1796004661.930717.140446839821888.prod-dose-smtp-3
          for <>; 
          Mon, 30 Nov 2026 11:11:01 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v3 2/2] xfrm: add ARIA GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Mon, 30 Nov 2026 02:10:59 +0000
Message-ID: <20261130021059.73163-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179583319029.3135.1719122173893517950@kernel.org>
References: <179583319029.3135.1719122173893517950@kernel.org>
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
X-TERRACE-SPAMMARK: NO       (SR:11.72)                     
  (by Terrace)                                                  
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796004661.930717.140446839821888.prod-dose-smtp-3
X-TERRACE-CLASSID: Terrace Spam system                                      

Thanks for the review.

The NFP offload issue is valid. I have prepared a fix to reject
unrecognized encryption algorithms with SADB_EALG_NONE, while
preserving the existing handling of AH and ChaCha20-Poly1305.

The fix returns -EOPNOTSUPP instead of -EINVAL to allow fallback
to software crypto.

I have also added test vectors for rfc3686(ctr(aria)) and
rfc4106(gcm(aria)), covering all three ARIA key lengths and all
three supported ICV lengths for GCM.

The changes have been compile-tested. I plan to run the crypto
self-tests before submitting v4.

Thanks,
Hong In-su

pw-bot: cr


