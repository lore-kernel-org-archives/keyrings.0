Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.235.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798499705;
	b=blBQmTYPRU59xsqvV96/iInQeLPAc1dFZnkbnUNq5EMKmf+jSp3e/Hembh+4Q0FKZkhx
	 wPmIXOx16xAZa3u1gl+oPGL+HJDYYfgB1KCNt3SfZW6UZalCXgintPWI/3gGKM274yYO4
	 1moEtqdlSWqlezt6R1f1lXDDL3IvyQacfH02byK7kynpqV8dxE8bKR7XYEBpL5SpuFr6x
	 apksdc4drjcDfkPzSxB722gwnglMxZVUPGmO6g9wUrdx4b7Mp41UOMNEjfWrjk8AtVQWF
	 lA+9I+udA6m746R4a+GY3iJM5F1PBB2cpzaNBujoquHXEyi/OSGaXZzKz6xx1Q4YrkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Mailpolicy:X-Policy-Status;
	bh=WZFCFIyqf1CjVAi1qSWgHSzyvwNkvEsbA+P50e+/VRE=;
	b=XAA6CXGbF/uqZrIvId96M/mf9CT2svTAJgnIWOHGk5rQpXxqSZRpAHbqpGtuKa4Omyhm
	 Rvhfv58IRdD074ji0lpBm1INCbQLl0OC7EAVBksZuS6Ogj0zlrUzANKspR9Pocvg3uFjH
	 3HkIPj+3yBRT2QBiG5pGnAxtXr/rWiIHfGmWCOOdKpbUByAiSnTqUIUMPLxE79zrbyyQ5
	 YvjQQaGIdIbsp3DBOuIpWYn/2IvgJSIkDfbcxwcMHXI8uc7XnmkA8pJ8mbCsEIs3gdKMj
	 /NPKgXNrwpXV+Ji7vr2bi/pQLRt9F7mpg5OOReL8lRxrnEjgpVodwdvhbR+7fPUhrWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.nycu.edu.tw;
	spf=pass smtp.mailfrom=cs.nctu.edu.tw;
	dkim=pass header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b="u8m/YdoG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.113.235.121
Received: from mailer1.cs.nctu.edu.tw (mailer1.cs.nctu.edu.tw [140.113.235.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B4D606A31F;
	Mon, 28 Dec 2026 23:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.nycu.edu.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.nctu.edu.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.nycu.edu.tw header.i=@cs.nycu.edu.tw header.a=rsa-sha256 header.s=20211117.mailer1.cs.nycu header.b=u8m/YdoG
Received: from csmail9.cs.nctu.edu.tw (csmail9.cc.cs.nctu.edu.tw [10.1.9.26])
	by mailer1.cs.nctu.edu.tw (Postfix) with ESMTP id BCE9F1840AE;
	Mon, 28 Dec 2026 23:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nycu.edu.tw;
	s=20211117.mailer1.cs.nycu; t=1798499701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WZFCFIyqf1CjVAi1qSWgHSzyvwNkvEsbA+P50e+/VRE=;
	b=u8m/YdoGo4md7BnqJjfaSiRxn6uGlCmhJw4FWAmLZPclyHp5pBHkUCbWo6UoKDRsI6tFT7
	7LWuxRLnAZn81oQjbw0c6BBrZ2f7lM/1wfl3qbXp0QmPCV1s3zJVaIG4aFUOwjPYmN+CtO
	no39BV2zjcjwJME5Px73pMjvy5U2rmg=
ARC-Seal: i=1; s=20191018.mailer1; d=cs.nctu.edu.tw; t=1798499701;
	a=rsa-sha256; cv=none;
	b=z8A7yQyFuY+8D/Q0KAHFleSr8U4CplvDXBFy97mLe40e0y651sJkA6vUtIyvWLdq6I8jL/
	+/pTC7fT+FrcfGiRyJfh8tch+JCnK+chOAz/kWAW2VFQV8enVzmLjvXUQ9smn10vF7AcA9
	rJYVUTWTIhFBgkfUI5miIZiF8Z1jm6OIvHgBoG/7JFGgIYSDBo8K5M09tNN00fKtpmN0N8
	ocVvhNWAIJSVfmyFgY44IcpCmipAgdZHK3Yvi57E2U4VlxyYFj51mMQa16kha/pvAV/0Ta
	8Di/mHK34fFw++YdJe/c26SYae2RMBmP9MWy2vmdbtfkDxoOXtWstj8Rc+HeANuM9d+jnx
	wZn6oKM0t87ibZEXPbjchTr4jXvkVyk1IBej1Gt9LOthCzaBCONO+p3gyxnf/I2XdPcmpr
	48t8/vAcNOQBDW/YvHx/5FlV8fYIWYaWzkGbvC5qK3wzWMtbFJX7VasxH16RAZVFTZNxar
	2lq4rweCnaE+zyPj0thezD0sEc4cNQ+MhieyxrkQ3x6/ZbgkMaoCeDwCOFchoqvNsxBxgd
	kW7L1+VL8ywzYjZRXtG56rGztMPVm8cpwhlPunOjIfRYXd/Uj3kVeXMiB1RkCJciLP9ZM5
	YxWEsO/j5EciK6WPfhDDxc17j2boKovfewclGnyCMqDsjloQP23Nw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=cs.nctu.edu.tw;
	s=20191018.mailer1; t=1798499701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WZFCFIyqf1CjVAi1qSWgHSzyvwNkvEsbA+P50e+/VRE=;
	b=zaeI6STbQFspJ5vWFh2aexibpigJ4ylZoaDUCRWB5L/ZN1AQQiiPNIRXmeLNq3c65ca3VU
	Hi0CVP9B+9KIYhaz1V5PqsWhikVJhY3Shl0yPPa/KpjZ62x49tF7hYbn2nfSm8T9izpkkS
	0Tm13QYtqXaljzEswFMuzeeWH/CwxFiKE3kfhS/w9y2w/y6XqzYzk+T5KZEUIGUl5iji1P
	RnUYumvtXldPMrIMndIB6q+Uor1V/A2wQtEzj/jX6kG887zFde+A3LcSGj2H3+oVw6uwSW
	YAo2cPXkc56vRH++utJg2MVWFhwKpOoh72aFqKxq/+qNOXDtuoAc9pVxE1uQKIec40+9wJ
	1jWKMONRp9qvH5mrQhhn3O4NNirZtvYn15lMoNgitMPD5l9c6RSLW+m55BPMamfScusZhV
	3JitN8Yirhn0cmMAS7Yq6oSrSq8tac6C+HvzAGHHpTQF1O0tLYTjqImcWFpSfZdMATMW5X
	93BhgD7KICq3uPvw1GbFNZ/v1OXO00hqLPgxO5fReJG6WEoe1NLkyzO6KcX+Ur1Ys0knaT
	95a42CdrW6Efk9xRAyNf4Qmi+eZ3/YoB0F8vxDbnRKCiYk4oxpUb8ho22qNHoVslp4kCq5
	wpUG2WbrjCw9/kIkS6GCoGR38cWFiqMtDRGflo6SRMcYwp3pgcXF4=
ARC-Authentication-Results: i=1;
	ORIGINATING;
	none
Received: from localhost.localdomain (unknown [140.113.105.19])
	(Authenticated sender: hctsai1006)
	by csmail9.cs.nctu.edu.tw (Postfix) with ESMTPA id AF87313F672;
	Tue, 29 Dec 2026 07:15:01 +0800 (CST)
From: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: dhowells@redhat.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, hctsai@linux.com
Subject: Re: [PATCH] Documentation: security: keys: process and thread
 keyrings use quota
Date: Tue, 29 Dec 2026 07:15:00 +0800
Message-ID: <179849970002.1993454.2091259585696518340@cs.nycu.edu.tw>
In-Reply-To: <azLlqS9nFnvuo8Ki@kernel.org>
References: <20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw>
 <azLlqS9nFnvuo8Ki@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailpolicy: cs.nycu.edu.tw
X-Policy-Status: accepted

On Tue, Dec 29, 2026 at 12:41:45AM +0200, Jarkko Sakkinen wrote:
> Please find a better phrasing for this.

Thanks, Jarkko. I've shortened the commit message and reworded
the quota paragraph for v2.

Hsiu-Chi
