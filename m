Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.61.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026763;
	b=YczUUXbMIXIP+uTIHifn77J5O3BzZVLSvQQFP1rDh1ZJc5t+VnpzqnfwIwv2KYJCnV2n
	 Nx8Wcl9vNC00PmihpKSrO6awKZ+l24a2V34v3NtjdyTSzmCEx/nktnvFy3ky0Qba38iHs
	 gcwtX5SExpDeOoCZWPoXI5aGRoJi5/vakJ6+Kzw5NZmMaHasE3jfqu1peCWGjjhxoJs/q
	 PtfkEAJhLZ1Zgh3cXtl8Ex0iUKyiBKH4JE4GMO2XCk5kc36qRvRMeaYruvtw4VV9omtXT
	 SgJFSifo6Y6SHRXhzzl4gf7V9/3RP6lLP1jJ2zmaRAxHOShOvbeVKR/TP0Otj2OeSKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026763;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=5D+H6y3ud+57PYcN5gUqt1ccZmUM9Q78uTOnQs/3vys=;
	b=zoO4YrYHZubX9LxNpSghCl9eR6QEyaE8AeuSahN973hKe34J3Rd36gZNL952XF1TnZZA
	 dbG8eZL9vqEWsBLROaSNWmbsdMZX+giiw3eJT064ENqV/GSrucZ7waQLbjLFQF+waxZbX
	 xDK6fqoRqNUFChBgrjToqgkXbD9Ylcggf5ev6nt7SJvR6jjNorSYtkhOOrRvA0Bapg9ux
	 MQFs6nbgQjf8YIwXnlDJgiCXhh33Ufn/+D1VdWpS5MskUdeLdMpW6gKLqd01YnuOE1K0P
	 /XUoXK6YoEhSSVCcSBqKs4OOjudHthdXqTLjiv/IxcyPMXnnQBZuqBj1U2jBR5uIcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.61.236
Received: from prod-dose-smtp-1.daouoffice.com (prod-dose-smtp-1.daouoffice.com [35.216.61.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467EA606A31C
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 08:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-1.daouoffice.com ([10.37.10.8]) 
          with ESMTP id 1796026723.804631.139660940445248.prod-dose-smtp-1
          for <>; 
          Mon, 30 Nov 2026 17:18:43 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: antony@phenome.org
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
Date: Mon, 30 Nov 2026 08:18:43 +0000
Message-ID: <20261130081843.48485-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw0p2zjsQtSZeCyG@bern>
References: <aw0p2zjsQtSZeCyG@bern>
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
X-TERRACE-SPAMMARK: NO       (SR:12.29)                     
  (by Terrace)                                                  
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796026723.804631.139660940445248.prod-dose-smtp-1
X-TERRACE-CLASSID: Terrace Spam system                                      

Hi Antony,

Thanks for your questions.

ARIA is not supported by upstream strongSwan. The tests were
performed using a locally modified version of strongSwan.
I should have made this clear in the cover letter.

We use ARIA in VPN products developed for the Korean market,
where there is a practical need for ARIA support.

There are currently no IANA-assigned IKEv2 transform IDs for
ARIA. Our implementation uses locally defined transform IDs,
and interoperability with standard IKEv2 implementations
has not been tested.

The motivation for this series is to allow the existing
ARIA implementations in the Linux crypto API to be used
through XFRM without maintaining local kernel patches.

The proposed XFRM changes are independent of IKEv2 transform
ID assignments and can also be used with manually configured SAs.

As a VPN software developer, my current work is focused on
implementation rather than protocol standardization.
I am not currently in a position to pursue IETF standardization
or IANA code point assignments for ARIA.

Thanks,
Hong In-su


